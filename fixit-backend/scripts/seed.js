const { connectDB, closeDB } = require('../src/shared/db');
const logger = require('../src/shared/logger');

const seed = async () => {
  await connectDB();
  logger.info('Seed complete (placeholder). Real seed data is added in Phase 2.');
  await closeDB();
  process.exit(0);
};

seed().catch((err) => {
  logger.error('Seed failed: %s', err.message);
  process.exit(1);
});
