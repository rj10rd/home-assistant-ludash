# Changelog

## 2026.12.18

- Update Ludash base image to [`2026.12.18`](https://github.com/TheDuffman85/linux-update-dashboard/releases/tag/2026.12.18).

## 2026.12.17

- Update Ludash base image to [`2026.12.17`](https://github.com/TheDuffman85/linux-update-dashboard/releases/tag/2026.12.17).

## 2026.12.16

- Initial Home Assistant add-on wrapping `ghcr.io/theduffman85/linux-update-dashboard:2026.12.16` (`amd64` and `aarch64`).
- Persistent SQLite database at `/data/ludash/dashboard.db` isolated from `/data/options.json`.
- Auto-generated and persisted encryption and session keys on first startup.
