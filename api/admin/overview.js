const { requireUser, sendJson } = require("../_lib/supabase");

function csvEscape(val) {
  const s = String(val ?? "");
  return /[",\n\r]/.test(s) ? `"${s.replace(/"/g, '""')}"` : s;
}

module.exports = async function handler(req, res) {
  if (req.method !== "GET") {
    return sendJson(res, 405, { error: "Method not allowed" });
  }

  const ctx = await requireUser(req, res);
  if (!ctx) return;
  const { user, admin } = ctx;

  // Verify admin authorisation via profiles.is_admin or ADMIN_EMAILS env var
  const { data: callerProfile } = await admin
    .from("profiles")
    .select("is_admin, email")
    .eq("id", user.id)
    .maybeSingle();

  const adminEmails = (process.env.ADMIN_EMAILS || "")
    .split(",")
    .map((e) => e.trim().toLowerCase())
    .filter(Boolean);

  const isAllowed = Boolean(
    callerProfile?.is_admin ||
    (user.email && adminEmails.includes(user.email.toLowerCase()))
  );

  if (!isAllowed) {
    return sendJson(res, 403, { error: "Admin authorisation required." });
  }

  const [profilesRes, attemptsRes, certsRes, waRes] = await Promise.all([
    admin.from("profiles").select("*").order("created_at", { ascending: false }),
    admin.from("quiz_attempts").select("*").order("started_at", { ascending: false }),
    admin.from("certificates").select("*").order("issued_at", { ascending: false }),
    admin.from("whatsapp_deliveries").select("*").order("requested_at", { ascending: false })
  ]);

  if (profilesRes.error) {
    return sendJson(res, 500, { error: "Failed to load student records." });
  }

  const profiles = profilesRes.data || [];
  const attempts = attemptsRes.data || [];
  const certs = certsRes.data || [];
  const deliveries = waRes.data || [];

  const attemptByUser = new Map();
  for (const a of attempts) {
    if (!attemptByUser.has(a.user_id) || a.status === "completed") {
      attemptByUser.set(a.user_id, a);
    }
  }

  const certByUser = new Map(certs.map((c) => [c.user_id, c]));
  const waByUser = new Map();
  for (const w of deliveries) {
    if (!waByUser.has(w.user_id)) waByUser.set(w.user_id, w);
  }

  const deptCounts = {};
  const yearCounts = {};
  const students = profiles.map((p) => {
    const att = attemptByUser.get(p.id);
    const cert = certByUser.get(p.id);
    const wa = waByUser.get(p.id);

    const dept = p.department || "Not Specified";
    const year = p.academic_year || "Not Specified";
    deptCounts[dept] = (deptCounts[dept] || 0) + 1;
    yearCounts[year] = (yearCounts[year] || 0) + 1;

    return {
      id: p.id,
      full_name: p.full_name,
      email: p.email,
      contact_number: `${p.country_code || "+91"} ${p.phone_number || ""}`.trim(),
      academic_year: p.academic_year || "—",
      department: p.department || "—",
      selected_stream: att?.selected_stream || "—",
      quiz_status: att ? (att.status === "completed" ? `Completed (${att.score}/${att.total_questions})` : "In Progress") : "Not Started",
      certificate_status: cert ? cert.certificate_number : "Pending",
      whatsapp_status: wa ? wa.delivery_status : "Not Requested",
      created_at: p.created_at
    };
  });

  const url = new URL(req.url, "http://localhost");
  if (url.searchParams.get("format") === "csv") {
    const headers = [
      "Student Name",
      "Email",
      "Contact Number",
      "Academic Year",
      "Department",
      "Selected Stream",
      "Quiz Status",
      "Certificate Status",
      "WhatsApp Status",
      "Registration Date"
    ];
    const lines = [headers.join(",")];
    for (const s of students) {
      lines.push(
        [
          s.full_name,
          s.email,
          s.contact_number,
          s.academic_year,
          s.department,
          s.selected_stream,
          s.quiz_status,
          s.certificate_status,
          s.whatsapp_status,
          s.created_at
        ]
          .map(csvEscape)
          .join(",")
      );
    }
    res.statusCode = 200;
    res.setHeader("Content-Type", "text/csv; charset=utf-8");
    res.setHeader("Content-Disposition", `attachment; filename="mindfulai-students-${new Date().toISOString().slice(0, 10)}.csv"`);
    return res.end(lines.join("\n"));
  }

  const stats = {
    totalStudents: profiles.length,
    engineeringCount: attempts.filter((a) => a.selected_stream === "Engineering").length,
    medicalCount: attempts.filter((a) => a.selected_stream === "Medical").length,
    completedQuizzes: attempts.filter((a) => a.status === "completed").length,
    certificatesIssued: certs.length,
    whatsappRequests: deliveries.length,
    whatsappSuccessful: deliveries.filter((d) => ["sent", "delivered", "read"].includes(d.delivery_status)).length,
    whatsappFailed: deliveries.filter((d) => d.delivery_status === "failed").length
  };

  return sendJson(res, 200, {
    stats,
    distributions: {
      departments: Object.entries(deptCounts).sort((a, b) => b[1] - a[1]),
      years: Object.entries(yearCounts).sort((a, b) => b[1] - a[1])
    },
    students
  });
};
