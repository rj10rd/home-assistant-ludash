#!/bin/bash
set -euo pipefail

OPTIONS_FILE="/data/options.json"
DATA_DIR="/data/ludash"
ENC_KEY_FILE="/data/.ha_encryption_key"
SECRET_KEY_FILE="/data/.ha_secret_key"

mkdir -p "$DATA_DIR"

read_option() {
  local key="$1"
  local default="$2"
  if [ -f "$OPTIONS_FILE" ]; then
    local val
    val="$(jq -r --arg k "$key" 'if has($k) and .[$k] != null then (.[$k] | tostring) else "" end' "$OPTIONS_FILE")"
    if [ -n "$val" ]; then
      printf '%s' "$val"
      return
    fi
  fi
  printf '%s' "$default"
}

# 1. Encryption key for SSH credentials (persisted in /data/.ha_encryption_key if omitted)
encryption_key="$(read_option "encryption_key" "")"
if [ -z "$encryption_key" ]; then
  if [ -s "$ENC_KEY_FILE" ]; then
    encryption_key="$(cat "$ENC_KEY_FILE")"
  else
    encryption_key="$(node -e "process.stdout.write(require('crypto').randomBytes(32).toString('base64'))")"
    printf '%s' "$encryption_key" > "$ENC_KEY_FILE"
    chmod 600 "$ENC_KEY_FILE"
    echo "[ha-ludash] Generated persistent encryption key in $ENC_KEY_FILE"
  fi
fi

# 2. Session signing secret (persisted in /data/.ha_secret_key if omitted)
secret_key="$(read_option "secret_key" "")"
if [ -z "$secret_key" ]; then
  if [ -s "$SECRET_KEY_FILE" ]; then
    secret_key="$(cat "$SECRET_KEY_FILE")"
  else
    secret_key="$(node -e "process.stdout.write(require('crypto').randomBytes(32).toString('base64'))")"
    printf '%s' "$secret_key" > "$SECRET_KEY_FILE"
    chmod 600 "$SECRET_KEY_FILE"
    echo "[ha-ludash] Generated persistent session secret in $SECRET_KEY_FILE"
  fi
fi

log_level="$(read_option "log_level" "info")"
min_schedule="$(read_option "min_schedule_interval_minutes" "5")"
base_url="$(read_option "base_url" "")"
trust_proxy="$(read_option "trust_proxy" "true")"

export NODE_ENV="production"
export LUDASH_ENCRYPTION_KEY="$encryption_key"
export LUDASH_SECRET_KEY="$secret_key"
export LUDASH_DB_PATH="$DATA_DIR/dashboard.db"
export LUDASH_PORT="3001"
export LUDASH_LOG_LEVEL="$log_level"
export LUDASH_MIN_SCHEDULE_INTERVAL_MINUTES="$min_schedule"
export LUDASH_TRUST_PROXY="$trust_proxy"

if [ -n "$base_url" ]; then
  export LUDASH_BASE_URL="$base_url"
fi

echo "[ha-ludash] Starting Ingress proxy (:8099 -> :3001)"
nginx -t
nginx

echo "[ha-ludash] Starting Ludash on port 3001 (DB: $LUDASH_DB_PATH, Log: $LUDASH_LOG_LEVEL)"

exec /app/entrypoint.sh "$@"
