# Runbook

## Setup commands
- `git clone <repo-url>`
- `cp app/config/app.env.example .env`
- `make build`
- `make up`
- `./scripts/test_smoke.sh`
- `./scripts/healthcheck.sh`
- `./scripts/backup_db.sh`

## Issues faced and resolutions
- **Issue:** MySQL container failed on first run due to wrong root password.
  **Resolution:** Ensured `MYSQL_ROOT_PASSWORD` in `.env` matched the one used by `backup_db.sh`.

- **Issue:** Smoke tests failed with HTTP 000.
  **Resolution:** Increased initial wait time before running `test_smoke.sh` and confirmed port mapping in `docker-compose.yml`.

## Assumptions and trade-offs
- The application uses a simple static PHP page rather than a full framework to keep build times low.
- Jenkins is configured with a Docker-capable agent and has access to the Docker daemon.
- Deployment is left as a documented placeholder since target infrastructure is unspecified.
