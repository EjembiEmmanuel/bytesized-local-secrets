# bytesized-local-secrets

A minimal demo of **injecting secrets at process start** instead of keeping them in plaintext `.env` files.

The app needs `API_KEY` and `DATABASE_URL`. This repo commits **placeholders only** — values live in macOS Keychain and are injected by a small wrapper script.

## Requirements

- **macOS** (uses Keychain)
- Node.js 18+

On Linux or Windows, the same pattern applies with other tools: `op run`, `doppler run`, or your cloud secret manager.

## Quick start

```bash
git clone <your-repo-url>
cd bytesized-local-secrets
npm install
./setup-keychain.sh
./with-secrets npm start
```

`setup-keychain.sh` seeds **fake demo values** by default so you can clone and run without typing anything. For custom values:

```bash
./setup-keychain.sh --interactive
```

## How it works

```text
Keychain  →  ./with-secrets npm start  →  process has env  →  no secret file in repo
```

1. **`npm start`** — fails without secrets (nothing in `.env`).
2. **Plaintext `.env`** — would work, but the file sits on disk in backups, Spotlight, and Slack attachments. Gitignore is not encryption.
3. **`./with-secrets npm start`** — reads from Keychain, exports env vars into the child process only. No `.env` with real values.

## Files

| File | Purpose |
|------|---------|
| `index.js` | Minimal app that requires `API_KEY` and `DATABASE_URL` |
| `with-secrets` | Reads Keychain, injects env, runs your command |
| `setup-keychain.sh` | Seeds demo secrets into Keychain |
| `.env.example` | Placeholders only — safe to commit |

## Same pattern at work

| Tool | Command |
|------|---------|
| 1Password | `op run --env-file=.env.tpl -- npm start` |
| Doppler | `doppler run -- npm start` |
| AWS / GCP | Fetch from secret manager at startup or via a wrapper |

## Do not commit real secrets

This repo uses fake demo credentials (`sk_demo_…`, fake Postgres URL). Never commit `.env` files with real API keys or database passwords.
