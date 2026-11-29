# FixIt Backend

Home repair booking service backend. Customers (Flutter app) create repair jobs, and technicians (Jetpack Compose app) accept and complete them.

## Stack

- Node.js (Active LTS), JavaScript CommonJS
- Express 5
- MongoDB Atlas + Mongoose (database: `fixit`)
- Zod validation
- JWT access tokens, opaque refresh tokens, Argon2id
- Socket.IO, Firebase Cloud Messaging
- Multer and Cloudinary
- Helmet, express-rate-limit, Pino

## Setup

1. Copy `.env.example` to `.env` and fill in the values:
   - `MONGODB_URI`: your MongoDB Atlas connection string (database `fixit` is appended automatically)
   - `JWT_SECRET`: a random secret at least 32 characters long
2. Install dependencies:
   ```
   npm install
   ```
3. Start the server:
   ```
   npm start
   ```
   For development:
   ```
   npm run dev
   ```
4. Seed the database (placeholder in Phase 0, full seed in Phase 2):
   ```
   npm run seed
   ```

## Health check

```
GET /health
```

Returns app and database status.

## Project structure

```
src/
  app.js            # Express app and route mounting
  server.js         # startup, shutdown, Socket.IO
  config/           # validated environment
  shared/           # db, errors, middleware, logger, event bus
  modules/
    auth/           # sessions, tokens, device tokens
    users/          # profiles, addresses, technician profile
    catalog/        # cities, districts, categories
    jobs/           # lifecycle, matching, photos, reviews
    chat/           # job messages
    realtime/       # socket authentication, rooms, events
    notifications/  # FCM adapter and event handlers
    uploads/        # Cloudinary upload and delete
scripts/seed.js
docs/openapi.yaml
docs/socket-events.md
.env.example
PROGRESS.md
```

## Security

Never commit `.env`. Secrets are excluded from version control.
