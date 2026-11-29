const mongoose = require('mongoose');
const config = require('../config');
const logger = require('./logger');

const DATABASE_NAME = 'fixit';

const normalizeUri = (uri) => {
  if (uri.includes(`/${DATABASE_NAME}`)) {
    return uri;
  }
  return uri.replace(/\/$/, '') + `/${DATABASE_NAME}`;
};

const connectDB = async () => {
  try {
    const uri = normalizeUri(config.MONGODB_URI);
    await mongoose.connect(uri, {
      serverSelectionTimeoutMS: 5000,
      socketTimeoutMS: 45000,
      family: 4,
    });
    logger.info('Connected to MongoDB Atlas (database: fixit)');
  } catch (err) {
    logger.error('MongoDB connection error: %s', err.message);
    process.exit(1);
  }
};

const closeDB = async () => {
  await mongoose.connection.close();
  logger.info('MongoDB connection closed');
};

module.exports = { connectDB, closeDB, mongoose };
