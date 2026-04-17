# DevOps Portfolio Demo

## Project overview
Small PHP + HTML web application with a MySQL backend, used to demonstrate containerisation, CI/CD with Jenkins, and operational scripting.

## Setup and prerequisites
- Docker and Docker Compose installed
- Optional: Jenkins for CI/CD pipeline execution
- bash and curl available on your machine

## How to run locally
The app is designed to run in Docker. For a pure local run, you can serve the `app/` directory with any PHP-capable web server and provision MySQL using `app/db/schema.sql` and `app/db/seed.sql`.

## How to run via Docker
1. Copy `app/config/app.env.example` to `.env` in the project root and adjust values as needed.
2. Build the images:

   ```bash
   make build
   ```

3. Start the stack:

   ```bash
   make up
   ```

4. Open `http://localhost:8080/index.html` in your browser.

5. Stop the stack:

   ```bash
   make down
   ```

## CI/CD pipeline explanation
The Jenkins pipeline defined in `ci/Jenkinsfile` contains the following stages:

1. Checkout – retrieves source code from SCM.
2. Lint / Validate – runs basic Dockerfile and shell validation and checks for required files.
3. Docker Build – builds the application image using the project Dockerfile.
4. Smoke Test – starts the stack with Docker Compose and runs `scripts/test_smoke.sh` against it.
5. Deploy – placeholder stage documenting how a production deployment could be performed.

## Scripts usage guide
- `scripts/healthcheck.sh` – checks if the web application is responding with HTTP 200 and exits with status 0 on success.
- `scripts/backup_db.sh` – performs a timestamped MySQL dump from the running DB container into `./backups`.
- `scripts/test_smoke.sh` – runs HTTP 200 checks against `/index.html` and `/about.html` and reports pass/fail.

## Known limitations and assumptions
- Authentication and complex business logic are intentionally omitted to keep the scope achievable within one day.
- Database access from the PHP layer is not fully implemented; the focus is on containerisation and operational aspects.
- Docker Compose is intended for local/dev use only and not as a production orchestration tool.
