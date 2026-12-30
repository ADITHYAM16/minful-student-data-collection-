const { requireUser, sendJson } = require("../_lib/supabase");

function csvEscape(val) {
  const s = String(val ?? "");
  return /[",\n\r]/.test(s) ? `"${s.replace(/"/g, '""')}"` : s;
}

function buildStreamSummary(students, attempts, certs, deliveries, streamName) {
  const filteredAttempts = attempts.filter((a) => a.selected_stream === streamName);
  const userIds = new Set(filteredAttempts.map((a) => a.user_id));
  const streamStudents = students.filter((s) => s.selected_stream === streamName);
  const completed = filteredAttempts.filter((a) => a.status === "completed");
  const avgScore = completed.length
    ? (completed.reduce((acc, a) => acc + (a.score || 0), 0) / completed.length).toFixed(1)
    : "0.0";

  const deptCounts = {};
  const yearCounts = {};
  for (const s of streamStudents) {
    const d = s.department && s.department !== "—" ? s.department : "Not Specified";
    const y = s.academic_year && s.academic_year !== "—" ? s.academic_year : "Not Specified";
    deptCounts[d] = (deptCounts[d] || 0) + 1;
    yearCounts[y] = (yearCounts[y] || 0) + 1;
  }

  return {
    stats: {
      totalParticipants: streamStudents.length,
      completedQuizzes: completed.length,
      inProgressQuizzes: filteredAttempts.filter((a) => a.status === "in_progress").length,
      averageScore: `${avgScore} / 5`,
      certificatesIssued: certs.filter((c) => userIds.has(c.user_id)).length,
      whatsappDelivered: deliveries.filter((d) => userIds.has(d.user_id) && ["sent", "delivered", "read"].includes(d.delivery_status)).length
    },
    distributions: {
      departments: Object.entries(deptCounts).sort((a, b) => b[1] - a[1]),
      years: Object.entries(yearCounts).sort((a, b) => b[1] - a[1])
    }
  };
}

module.exports = async function handler(req, res) {
  if (req.method !== "GET") {
    return sendJson(res, 405, { error: "Method not allowed" });
  }

  const ctx = await requireUser(req, res);
  if (!ctx) return;
  const { user, admin } = ctx;

  const { data: callerProfile } = await admin
    .from("profiles")
    .select("is_admin, email")
    .eq("id", user.id)
    .maybeSingle();

  const adminEmails = (process.env.ADMIN_EMAILS || "admin@mindfulai.in,admin@minfulai.in")
    .split(",")
    .map((e) => e.trim().toLowerCase())
    .filter(Boolean);

  const isAllowed = Boolean(
    callerProfile?.is_admin ||
    user.app_metadata?.role === "admin" ||
    user.user_metadata?.is_admin ||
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

  const profiles = (profilesRes.data || []).filter(
    (p) => !p.is_admin && !(p.email && adminEmails.includes(p.email.toLowerCase()))
  );
  const studentIds = new Set(profiles.map((p) => p.id));
  const attempts = (attemptsRes.data || []).filter((a) => studentIds.has(a.user_id));
  const certs = (certsRes.data || []).filter((c) => studentIds.has(c.user_id));
  const deliveries = (waRes.data || []).filter((w) => studentIds.has(w.user_id));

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
      college_name: p.college_name || "—",
      department: p.department || "—",
      selected_stream: att?.selected_stream || "—",
      attempt_state: att ? att.status : "not_started",
      quiz_status: att ? (att.status === "completed" ? `Completed (${att.score}/${att.total_questions})` : "In Progress") : "Not Started",
      certificate_status: cert ? cert.certificate_number : "Pending",
      whatsapp_status: wa ? wa.delivery_status : "Not Requested",
      created_at: p.created_at
    };
  });

  const url = new URL(req.url, "http://localhost");
  const streamFilter = url.searchParams.get("stream");
  if (url.searchParams.get("format") === "csv") {
    const exportRows = streamFilter
      ? students.filter((s) => s.selected_stream.toLowerCase() === streamFilter.toLowerCase())
      : students;

    const headers = [
      "Student Name",
      "Email",
      "Contact Number",
      "Academic Year",
      "College Name",
      "Department",
      "Selected Stream",
      "Quiz Status",
      "Certificate Status",
      "WhatsApp Status",
      "Registration Date"
    ];
    const lines = [headers.join(",")];
    for (const s of exportRows) {
      lines.push(
        [
          s.full_name,
          s.email,
          s.contact_number,
          s.academic_year,
          s.college_name,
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
    const suffix = streamFilter ? streamFilter.toLowerCase() : "all-students";
    res.statusCode = 200;
    res.setHeader("Content-Type", "text/csv; charset=utf-8");
    res.setHeader("Content-Disposition", `attachment; filename="mindfulai-${suffix}-${new Date().toISOString().slice(0, 10)}.csv"`);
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
    engineering: buildStreamSummary(students, attempts, certs, deliveries, "Engineering"),
    medical: buildStreamSummary(students, attempts, certs, deliveries, "Medical"),
    students
  });
};
