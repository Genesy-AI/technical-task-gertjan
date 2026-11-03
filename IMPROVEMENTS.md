# Improvements

## Email verification
- Leads are verified one at a time inside a single HTTP request. With retries, each failing lead adds about 5s, so selecting several slow leads keeps the request open for a long time. Options: run the workflows in parallel (`Promise.allSettled`), or start them async and let the frontend poll or receive status updates.

## Testing
- Unit test coverage is limited to `messageGenerator` and `csvParser`. Add tests across the project, especially the Express routes in `backend/src/index.ts` and their logic (e.g. with supertest and a mocked Prisma), and the Temporal workflows (e.g. retry behaviour of `verifyEmailWorkflow` with `@temporalio/testing`).
