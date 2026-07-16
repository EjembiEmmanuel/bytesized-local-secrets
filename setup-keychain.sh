#!/usr/bin/env bash
# Seed demo secrets into macOS Keychain.
# Default: well-known fake values (clone-and-run). Use --interactive for custom values.
set -euo pipefail

SERVICE="bytesized-local-secrets"
DEMO_API_KEY="sk_demo_not_a_real_key_abc123"
DEMO_DATABASE_URL="postgres://demo_user:demo_password@localhost:5432/myapp"

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "This demo requires macOS Keychain." >&2
  echo "On other platforms, use op run, doppler run, or your cloud secret manager." >&2
  exit 1
fi

keychain_has_item() {
  security find-generic-password -s "$SERVICE" -a "$1" >/dev/null 2>&1
}

add_secret() {
  local account="$1"
  local value="$2"
  security add-generic-password \
    -s "$SERVICE" \
    -a "$account" \
    -w "$value" \
    -U \
    >/dev/null
  echo "  $account"
}

interactive=false
if [[ "${1:-}" == "--interactive" ]]; then
  interactive=true
fi

if keychain_has_item API_KEY || keychain_has_item DATABASE_URL; then
  echo "Keychain items already exist for service '$SERVICE'."
  echo "They will be updated (-U)."
fi

if $interactive; then
  echo "Enter demo secret values (not stored in this repo):"
  read -rsp "API_KEY: " API_KEY
  echo
  read -rsp "DATABASE_URL: " DATABASE_URL
  echo
  if [[ -z "$API_KEY" || -z "$DATABASE_URL" ]]; then
    echo "Both values are required." >&2
    exit 1
  fi
else
  API_KEY="$DEMO_API_KEY"
  DATABASE_URL="$DEMO_DATABASE_URL"
  echo "Using fake demo values (not real credentials)."
fi

echo "Seeding Keychain service: $SERVICE"
add_secret API_KEY "$API_KEY"
add_secret DATABASE_URL "$DATABASE_URL"
echo "Done. Verify with: ./with-secrets npm start"
