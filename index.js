require("dotenv").config();

const apiKey = process.env.API_KEY;
const databaseUrl = process.env.DATABASE_URL;

if (!apiKey || !databaseUrl) {
  console.error("Missing secrets — app cannot start.");
  console.error(`  API_KEY:        ${apiKey ? "(set)" : "(missing)"}`);
  console.error(`  DATABASE_URL:   ${databaseUrl ? "(set)" : "(missing)"}`);
  console.error("");
  console.error("Run: ./setup-keychain.sh && ./with-secrets npm start");
  process.exit(1);
}

function maskSecret(value) {
  if (value.length <= 8) return "****";
  return `${value.slice(0, 8)}...`;
}

function maskDatabaseUrl(url) {
  return url.replace(/:([^:@/]+)@/, ":****@");
}

console.log("App started successfully.");
console.log(`  API_KEY:        ${maskSecret(apiKey)}`);
console.log(`  DATABASE_URL:   ${maskDatabaseUrl(databaseUrl)}`);
console.log("");
console.log("Secrets were injected at process start — not read from a committed file.");
