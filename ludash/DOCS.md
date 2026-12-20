# Linux Update Dashboard (Ludash) Add-on

Self-hosted dashboard to monitor and run package and container updates across your Linux, OpenWrt, and FreeBSD hosts over SSH ([TheDuffman85/linux-update-dashboard](https://github.com/TheDuffman85/linux-update-dashboard)).

## First-Time Setup

1. Install and start the **Linux Update Dashboard (Ludash)** add-on.
2. Enable **Show in sidebar** on the add-on's **Info** tab to access Ludash directly from the Home Assistant sidebar (via Ingress), or click **Open Web UI** (`:3001`) for direct access.
3. Create your admin account and start adding hosts. All data (SQLite database `/data/ludash/dashboard.db`, encrypted SSH credentials, schedules, and backups) is persisted in Home Assistant's `/data` volume across updates and restarts.

> **Note:** Passkeys / WebAuthn and OIDC callbacks require a direct HTTPS origin (`http(s)://<HOST>:3001` or a reverse proxy with `base_url` configured), as browsers restrict Passkeys inside iframes.

## Configuration Options

| Option | Default | Description |
| --- | --- | --- |
| `encryption_key` | *(auto-generated)* | Encryption key for SSH credentials. Leave blank to auto-generate and persist in `/data/.ha_encryption_key`. |
| `secret_key` | *(auto-generated)* | Session signing secret. Leave blank to auto-generate and persist in `/data/.ha_secret_key`. |
| `log_level` | `info` | Server log verbosity (`error`, `warn`, `info`, `debug`, `trace`). |
| `min_schedule_interval_minutes` | `5` | Minimum interval (minutes) allowed for scheduled update checks. |
| `base_url` | `""` | Optional public base URL for OIDC redirects behind a reverse proxy. |
| `trust_proxy` | `false` | Trust `X-Forwarded-*` headers from a reverse proxy. |
