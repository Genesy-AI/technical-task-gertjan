# Improvements

Add later: Add ratings (1-5) for value and effort to help with priorities.

## Product
###  Email verification
- Leads are verified one at a time inside a single HTTP request. With retries, each failing lead adds about 5s, so selecting several slow leads keeps the request open for a long time. Options: run the workflows in parallel (`Promise.allSettled`), or start them async and let the frontend poll or receive status updates.

### Lead fields
- `phoneNumber` and `linkedInUrl` are not validated in the CSV parser or the backend, so values like `not-a-url` or a Facebook URL are imported as-is. Option: show a warning and leave the field empty, like `yearsAtCurrentCompany`.

## Codebase
### API validation
- Routes don't validate input values, so any data reaches the business logic and the database. Validate at the route (e.g. with zod according to OpenAPI specs) and reject bad input early with a clear 400 response.

### Testing
- Unit test coverage is limited to `messageGenerator` and `csvParser`. Add tests across the project, especially the Express routes in `backend/src/index.ts` and their logic (e.g. with supertest and a mocked Prisma), and the Temporal workflows (e.g. retry behaviour of `verifyEmailWorkflow` with `@temporalio/testing`).
- The frontend has no component tests. Add them (e.g. with React Testing Library), starting with the searchable field dropdown in `MessageTemplateModal` (filtering, keyboard navigation, insert at cursor, Escape handling).

### API standards
- No API versioning or contract (e.g. OpenAPI), and error handling and HTTP status codes are inconsistent across routes.

### Code structure
- `backend/src/index.ts` mixes routing and business logic in single handler functions. Move the logic into separate modules so it can be reused and unit tested without Express.

### Field definitions
- Field definitions are spread across the backend and frontend (schema, bulk route, types, CSV parser, table, import modal, message fields). Adding a field means editing many files and it's easy to miss one. A central field definition would make this safer and easier to extend.

### Hardcoded config
- Addresses and ports (Temporal `localhost:7233`, backend port `4000`) are hardcoded. Move them to `.env`.

### Temporal connection
- Every verify request opens a new Temporal connection. Create one client at startup and reuse it.

