# Linux Update Dashboard (Ludash) Home Assistant Add-on Repository

This repository packages [Linux Update Dashboard (Ludash)](https://github.com/TheDuffman85/linux-update-dashboard) (`2026.12.16`) as a Home Assistant App (Add-on) so you can monitor and run updates across your Linux servers, containers, and OpenWrt/FreeBSD hosts over SSH from Home Assistant.

## Included Add-ons

- **[Linux Update Dashboard (Ludash)](./ludash/README.md)** (`ludash`): Self-hosted multi-system Linux update dashboard with Web UI on port `3001` and persistent SQLite storage.

## Installation

### Option 1: Local Add-on

1. Copy the [`ludash/`](./ludash) folder into `/addons/ludash` on your Home Assistant host.
2. Go to **Settings → Apps (Add-ons) → Add-on Store → ⋮ → Check for updates**.
3. Scroll down to **Local add-ons**, select **Linux Update Dashboard (Ludash)**, and click **Install**.

### Option 2: Git Repository

1. Push this directory (`home-assistant-ludash`) to a public GitHub repository.
2. In Home Assistant, go to **Settings → Apps (Add-ons) → Add-on Store → ⋮ → Repositories**.
3. Paste your repository URL and click **Add**.
4. Install **Linux Update Dashboard (Ludash)** from the store.

## Automated Updates

This repository includes [`.github/workflows/update-ludash.yml`](.github/workflows/update-ludash.yml), which checks `TheDuffman85/linux-update-dashboard` daily for new releases, verifies the multi-arch container image on `ghcr.io`, and automatically bumps `ludash/Dockerfile`, `ludash/config.yaml`, and `ludash/CHANGELOG.md`.
