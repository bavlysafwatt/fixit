require('./config');
const http = require('http');
const app = require('./app');
const { connectDB, closeDB } = require('./shared/db');
const logger = require('./shared/logger');
const { initRealtime } = require('./modules/realtime/realtime.service');
const { initNotifications } = require('./modules/notifications/notification.handlers');

const PORT = process.env.PORT || 3000;

let server = null;

const start = async () => {
  await connectDB();

  const httpServer = http.createServer(app);

  initRealtime(httpServer);
  initNotifications();

  server = httpServer.listen(PORT, () => {
    logger.info(
      'FixIt backend listening on port %s (environment: %s)',
      PORT,
      process.env.NODE_ENV
    );
  });
};

start().catch((err) => {
  logger.error('Failed to start server: %s', err.message);
  process.exit(1);
});

const shutdown = async (signal) => {
  logger.info('%s received, shutting down gracefully', signal);

  if (server) {
    server.close(async () => {
      await closeDB();
      logger.info('HTTP server and database connection closed');
      process.exit(0);
    });
  } else {
    await closeDB();
    process.exit(0);
  }
};

process.on('SIGTERM', () => shutdown('SIGTERM'));
process.on('SIGINT', () => shutdown('SIGINT'));

process.on('unhandledRejection', (reason, promise) => {
  logger.error('Unhandled Rejection at:', promise, 'reason:', reason);
  if (server) {
    server.close(() => process.exit(1));
  } else {
    process.exit(1);
  }
});

process.on('uncaughtException', (err) => {
  logger.error('Uncaught Exception: %s', err.message);
  process.exit(1);
});
