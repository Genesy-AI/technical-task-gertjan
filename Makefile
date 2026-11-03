.PHONY: install run run-dev reset test coverage

# Install dependencies and set up the local database (run once).
install:
	cd backend && pnpm install && pnpm migrate:dev && pnpm gen:prisma
	cd frontend && pnpm install

# Build and run Temporal, the backend and the frontend as production builds. Ctrl+C stops all three.
run:
	cd backend && pnpm run build
	cd frontend && pnpm run build
	@trap 'kill 0' INT TERM EXIT; \
	temporal server start-dev & \
	until nc -z localhost 7233; do sleep 1; done; \
	(cd backend && pnpm start) & \
	(cd frontend && pnpm run preview) & \
	wait

# Run Temporal, the backend and the frontend with live reload. Ctrl+C stops all three.
run-dev:
	@trap 'kill 0' INT TERM EXIT; \
	temporal server start-dev & \
	until nc -z localhost 7233; do sleep 1; done; \
	(cd backend && pnpm run dev) & \
	(cd frontend && pnpm run dev) & \
	wait

# Restore the database that ships with the repo. Stop the backend first.
reset:
	cp backend/prisma/dev.db.bak backend/prisma/dev.db

# Run the backend and frontend unit tests once.
test:
	cd backend && pnpm exec vitest run
	cd frontend && pnpm exec vitest run

# Run the unit tests with a coverage report.
coverage:
	cd backend && pnpm exec vitest run --coverage
	cd frontend && pnpm exec vitest run --coverage
