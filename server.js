const http = require("http");
const fs = require("fs");
const path = require("path");

// Load .env.local and .env if present
for (const envFile of [".env.local", ".env"]) {
  const envPath = path.join(__dirname, envFile);
  if (!fs.existsSync(envPath)) continue;
  for (const line of fs.readFileSync(envPath, "utf8").split(/\r?\n/)) {
    const trimmed = line.trim();
    if (!trimmed || trimmed.startsWith("#")) continue;
    const eq = trimmed.indexOf("=");
    if (eq > 0) {
      const k = trimmed.slice(0, eq).trim();
      const v = trimmed.slice(eq + 1).trim().replace(/^["']|["']$/g, "");
      if (!process.env[k]) process.env[k] = v;
    }
  }
}

const MIME = {
  ".html": "text/html; charset=utf-8",
  ".css": "text/css; charset=utf-8",
  ".js": "application/javascript; charset=utf-8",
  ".json": "application/json; charset=utf-8",
  ".png": "image/png",
  ".jpg": "image/jpeg",
  ".jpeg": "image/jpeg",
  ".webp": "image/webp",
  ".mp4": "video/mp4",
  ".svg": "image/svg+xml",
  ".ico": "image/x-icon"
};

const API_ROUTES = {
  "/api/profile/me": "./api/profile/me.js",
  "/api/workflow/progress": "./api/workflow/progress.js",
  "/api/quiz/start": "./api/quiz/start.js",
  "/api/quiz/complete": "./api/quiz/complete.js",
  "/api/certificate/issue": "./api/certificate/issue.js",
  "/api/whatsapp/send-certificate": "./api/whatsapp/send-certificate.js",
  "/api/whatsapp/webhook": "./api/whatsapp/webhook.js",
  "/api/admin/overview": "./api/admin/overview.js"
};

const server = http.createServer(async (req, res) => {
  const urlPath = (req.url || "/").split("?")[0];

  if (API_ROUTES[urlPath]) {
    const chunks = [];
    req.on("data", (c) => chunks.push(c));
    req.on("end", async () => {
      req.body = Buffer.concat(chunks).toString("utf8");
      try {
        await require(API_ROUTES[urlPath])(req, res);
      } catch (err) {
        res.statusCode = 500;
        res.setHeader("Content-Type", "application/json");
        res.end(JSON.stringify({ error: err.message || "Internal server error" }));
      }
    });
    return;
  }

  let decodedPath = urlPath;
  try {
    decodedPath = decodeURIComponent(urlPath);
  } catch {
    res.statusCode = 400;
    res.end("Bad request");
    return;
  }

  const rel = decodedPath === "/" ? "index.html" : decodedPath.replace(/^\/+/, "");
  const filePath = path.join(__dirname, rel);
  if (!filePath.startsWith(__dirname) || !fs.existsSync(filePath) || fs.statSync(filePath).isDirectory()) {
    res.statusCode = 404;
    res.end("Not found");
    return;
  }

  const ext = path.extname(filePath).toLowerCase();
  res.setHeader("Content-Type", MIME[ext] || "application/octet-stream");
  fs.createReadStream(filePath).pipe(res);
});

const BASE_PORT = Number(process.env.PORT) || 3000;

function startListening(port, retriesLeft = 10) {
  server.once("error", (err) => {
    if (err.code === "EADDRINUSE" && retriesLeft > 0) {
      console.warn(`Port ${port} is already in use. Trying port ${port + 1}...`);
      startListening(port + 1, retriesLeft - 1);
      return;
    }
    throw err;
  });

  server.listen(port, () => {
    console.log(`Student Portal: http://localhost:${port}`);
    console.log(`Admin Portal:   http://localhost:${port}/admin.html`);
  });
}

startListening(BASE_PORT);
