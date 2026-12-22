# FixIt

A home repair booking platform. Customers request repair jobs, matching technicians accept and complete them, and both sides track the work, chat and get notified in real time.

Three projects live in this repository:

| Folder | What it is | Stack |
| --- | --- | --- |
| [`fixit-backend`](fixit-backend) | REST API, realtime and push server | Node.js, Express 5, MongoDB Atlas, Mongoose, Socket.IO, Firebase Cloud Messaging |
| [`fixit-customer`](fixit-customer) | Customer mobile app | Flutter, Clean Architecture, Cubit (`flutter_bloc`), get_it, Dio, go_router |
| [`fixit-technician`](fixit-technician) | Technician Android app | Kotlin, Jetpack Compose, Material 3, Hilt, Retrofit, Navigation Compose |

## Product

- **Accounts** with a fixed role: `CUSTOMER` or `TECHNICIAN`.
- **Catalog** of cities, districts and repair categories.
- **Saved addresses** for customers, and a technician profile with served categories, districts and availability.
- **Jobs** with a strict lifecycle: `PENDING` → `ACCEPTED` → `ON_THE_WAY` → `IN_PROGRESS` → `COMPLETED`, or `CANCELLED` by the customer while still early.
- **Matching**: a job is offered to technicians whose categories and districts both match it.
- **Photos** attached to jobs (Cloudinary).
- **Reviews** by the customer after completion, with a technician rating.
- **Chat** inside each job, over REST with Socket.IO live delivery.
- **Push notifications** for job updates and new messages.
- **Bilingual apps** (English and Arabic) with full RTL.

## Architecture

### Backend - modular monolith

One process, one MongoDB database (`fixit`), feature modules: `auth`, `users`, `catalog`, `jobs`, `chat`, `realtime`, `notifications`, `uploads`.

- Base path `/api/v1`; only register, login, refresh and health are public.
- JWT access tokens (15 min) + opaque rotating refresh tokens (30 days, hashed at rest), Argon2id passwords.
- Responses: `{"data": ...}`, lists add `hasMore`, errors are `{"error": {"code", "message", "details"}}`.
- Transactional job acceptance and chat writes (MongoDB sessions), post-commit in-process events feeding Socket.IO and FCM.
- Zod validation, Helmet, CORS allowlist, rate limiting, Pino logging with redacted authorization headers.

### Customer app - Flutter

Clean Architecture per feature (`data` / `domain` / `presentation`) with Cubit-only state: splash, auth, profile, addresses, catalog, jobs, chat. Dio with a single-flight token refresh, Socket.IO realtime, Firebase Messaging push.

### Technician app - Android

Clean Architecture per feature with MVVM and Hilt: auth, profile, technician setup, jobs (available, detail, lifecycle), chat. Retrofit/OkHttp with a single-flight token authenticator, Socket.IO realtime, Firebase Messaging push.

Both apps share one visual identity: the same teal Material 3 palette (`#006A60` light / `#53DBCA` dark), IBM Plex Sans Arabic, and matching shapes.

## Getting started

Start the backend first, then the app you want to use.

### 1. Backend

```bash
cd fixit-backend
npm install
# create .env (see .env.example) with MONGODB_URI, JWT_SECRET, Cloudinary and optional Firebase keys
npm run seed
npm start          # http://localhost:3000, health at /health
```

### 2. Customer app

```bash
cd fixit-customer
flutter pub get
# create .env from .env.example with API_BASE_URL (e.g. http://<PC-LAN-IP>:3000/api/v1)
flutter run
```

### 3. Technician app

```bash
cd fixit-technician
# set BASE_URL in gradle.properties (e.g. http://<PC-LAN-IP>:3000/)
# put google-services.json in app/
./gradlew assembleDebug
```

Physical devices must reach your machine (same Wi-Fi, firewall open on port 3000), or use `adb reverse tcp:3000 tcp:3000`.

## Documentation

Each project keeps its own docs:

- `fixit-backend`: `README.md`, `PROGRESS.md`, `docs/openapi.yaml`, `docs/socket-events.md`
- `fixit-customer`: `README.md`, `PROGRESS.md`, `FixIt-Customer-App-Implementation-Plan.md`
- `fixit-technician`: `README.md`, `PROGRESS.md`, `FixIt-Technician-App-Implementation-Plan.md`

## Security

Secrets are never committed: `.env` files, keystores and Firebase config are local. Passwords are hashed with Argon2id, refresh tokens are stored hashed and rotated, and authorization headers are redacted from logs.
