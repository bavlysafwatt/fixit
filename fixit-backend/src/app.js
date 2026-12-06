const express = require('express');
const helmet = require('helmet');
const cors = require('cors');
const rateLimit = require('express-rate-limit');
const pinoHttp = require('pino-http');
const { mongoose } = require('./shared/db');
const logger = require('./shared/logger');
const { errorHandler } = require('./shared/error');

const app = express();

// Request logging
app.use(pinoHttp({ logger }));

// CORS: comma-separated allowlist via CORS_ORIGIN, or all origins when unset
const corsOrigin = process.env.CORS_ORIGIN
  ? process.env.CORS_ORIGIN.split(',').map((origin) => origin.trim())
  : '*';
app.use(cors({ origin: corsOrigin }));

// Security headers
app.use(helmet());

// Body limits
app.use(express.json({ limit: '100kb' }));
app.use(express.urlencoded({ extended: true, limit: '100kb' }));

// Rate limit for public/auth endpoints (stricter limit applied in auth module)
app.use(
  '/api/v1/auth',
  rateLimit({
    windowMs: 15 * 60 * 1000,
    max: 20,
    standardHeaders: true,
    legacyHeaders: false,
  })
);

// Public health endpoint: reports app and database status
app.get('/health', (_req, res) => {
  const readyStates = {
    0: 'disconnected',
    1: 'connected',
    2: 'connecting',
    3: 'disconnecting',
  };
  const database = readyStates[mongoose.connection.readyState] || 'unknown';
  res.json({
    status: 'ok',
    service: 'fixit-backend',
    environment: process.env.NODE_ENV || 'development',
    database,
  });
});

// Module routes
app.use('/api/v1/auth', require('./modules/auth/auth.routes'));
app.use('/api/v1', require('./modules/users/users.routes'));
app.use('/api/v1', require('./modules/catalog/catalog.routes'));
app.use('/api/v1/jobs', require('./modules/jobs/job.routes'));
app.use('/api/v1/jobs', require('./modules/chat/chat.routes'));

// 404 for unknown routes
app.use((_req, _res, next) => {
  const err = new Error('Not found');
  err.statusCode = 404;
  err.code = 'NOT_FOUND';
  next(err);
});

// Global error handler
app.use(errorHandler);

module.exports = app;
