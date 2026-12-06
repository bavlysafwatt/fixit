# FixIt Backend

Home repair booking service backend. Customers create repair jobs and technicians accept and complete them. Built as a modular monolith: one codebase, one process, one database.

## Stack

- Node.js (Active LTS), JavaScript CommonJS
- Express 5
- MongoDB Atlas + Mongoose (database: `fixit`)
- Zod validation
- JWT access tokens, opaque refresh tokens, Argon2id password hashing
- Socket.IO for real time, Firebase Cloud Messaging for push
- Multer + Cloudinary for photos
- Helmet, CORS, express-rate-limit, Pino logging

## Requirements

- Node.js 20+ (LTS)
- npm
- A MongoDB Atlas cluster (transactions require a replica set; Atlas clusters are replica sets)
- Optional: Cloudinary account (photo upload), Firebase project (push notifications)

## Setup

1. Install dependencies:

   ```
   npm install
   ```

2. Copy `.env.example` to `.env` and fill in the values:

   ```
   NODE_ENV=development
   PORT=3000
   CORS_ORIGIN=

   MONGODB_URI=mongodb+srv://<USER>:<PASS>@cluster.mongodb.net

   JWT_SECRET=<at least 32 random characters>
   JWT_ACCESS_EXPIRY=15m
   REFRESH_TOKEN_EXPIRY=30d

   CLOUDINARY_CLOUD_NAME=
   CLOUDINARY_API_KEY=
   CLOUDINARY_API_SECRET=
   APP_NAME=fixit

   FIREBASE_SERVICE_ACCOUNT=
   ```

   The database name `fixit` is appended automatically if missing from `MONGODB_URI`.

3. Seed the catalog (idempotent):

   ```
   npm run seed
   ```

## Scripts

| Command | Description |
| --- | --- |
| `npm run dev` | Start with nodemon (requires nodemon installed globally) |
| `npm start` | Start the server |
| `npm run seed` | Seed cities, districts and categories |

## Health check

```
GET /health
```

Returns app and database status:

```json
{"status":"ok","service":"fixit-backend","environment":"development","database":"connected"}
```

## Documentation

- `docs/openapi.yaml` - REST API contract (OpenAPI 3)
- `docs/socket-events.md` - Socket.IO events, FCM payloads and reconnect behavior
- `PROGRESS.md` - completed phases, manual check results and known limitations

## Environment variables

| Variable | Required | Description |
| --- | --- | --- |
| `NODE_ENV` | No | `development`, `production` or `test` (default `development`) |
| `PORT` | No | HTTP port (default `3000`) |
| `CORS_ORIGIN` | No | Comma-separated origin allowlist; all origins when unset |
| `MONGODB_URI` | Yes | MongoDB Atlas connection string |
| `JWT_SECRET` | Yes | Secret for signing access tokens (min 32 chars) |
| `JWT_ACCESS_EXPIRY` | No | Access token lifetime (default `15m`) |
| `REFRESH_TOKEN_EXPIRY` | No | Refresh token lifetime (default `30d`) |
| `CLOUDINARY_CLOUD_NAME` | For photos | Cloudinary cloud name |
| `CLOUDINARY_API_KEY` | For photos | Cloudinary API key |
| `CLOUDINARY_API_SECRET` | For photos | Cloudinary API secret |
| `APP_NAME` | No | Cloudinary folder prefix (default `fixit`) |
| `FIREBASE_SERVICE_ACCOUNT` | For push | Firebase service account JSON (single line); pushes are disabled when empty |

Never commit `.env`.

## Project structure

```
src/
  app.js            # Express app, middleware, route mounting
  server.js         # startup, Socket.IO, notifications, graceful shutdown
  config/
    index.js        # validated environment
  shared/
    catchAsync.js
    db.js
    error.js
    eventBus.js
    logger.js
    middleware/
      auth.middleware.js
      validate.middleware.js
  modules/
    auth/           # register, login, refresh, logout, FCM token, user model
    users/          # profile, addresses, technician profile
    catalog/        # cities, districts, categories
    jobs/           # lifecycle, matching, photos, reviews
    chat/           # job messages
    realtime/       # socket authentication, rooms, events
    notifications/  # FCM adapter and event handlers
    uploads/        # Cloudinary
scripts/seed.js
docs/
  openapi.yaml
  socket-events.md
```

## Deployment notes

- Single instance for v1 (Socket.IO rooms are in memory).
- Set `NODE_ENV=production` and configure all required environment variables on the host.
- Ensure the host's IP is allowed in Atlas network access.
- Run behind a reverse proxy that supports WebSocket upgrades for Socket.IO (e.g. nginx with `Upgrade`/`Connection` headers).
- Start with `npm start`. The app exposes `GET /health` for uptime checks.
- Push notifications are optional: without `FIREBASE_SERVICE_ACCOUNT` the server logs a warning and keeps running.
- Do not deploy or create external services without the owner's approval.

## Security

- Passwords hashed with Argon2id.
- Access tokens are short-lived JWTs (HS256 pinned); refresh tokens are opaque, hashed at rest, rotated on refresh and revocable on logout.
- Auth endpoints are rate limited.
- Authorization headers are redacted from logs.
- Uploads are limited to 5 MB, at most 5 photos per job, JPEG/PNG/WebP verified by content.
