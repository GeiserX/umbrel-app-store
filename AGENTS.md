# Agent instructions

This repo is an Umbrel community app store. umbrelOS reads it straight from GitHub.

- `umbrel-app-store.yml` holds the store id, `geiserx`. Every app folder and app id starts with `geiserx-`.
- Each app folder holds `umbrel-app.yml`, `docker-compose.yml` and, when needed, `exports.sh` and `data/`.
- `APP_HOST` in `docker-compose.yml` is `<app id>_<service>_1`.
- Pin every image as `name:version@sha256:<index digest>`. Never `:latest`.
- When you bump an app, change `version`, `releaseNotes` and the image tag and digest together.
- Validate with `docker compose config`, with dummy `APP_DATA_DIR`, `APP_PASSWORD` and app variables, plus an
  override that gives `app_proxy` an image. umbrelOS injects that service itself.
- Never put real hostnames, IP addresses or earnings in this repo.
