const { initializeApp, cert, getApps } = require('firebase-admin/app');
const { getMessaging } = require('firebase-admin/messaging');
const logger = require('../../shared/logger');

let enabled = false;

const initFirebase = () => {
  if (getApps().length > 0) {
    enabled = true;
    return;
  }

  if (!process.env.FIREBASE_SERVICE_ACCOUNT) {
    logger.warn('FIREBASE_SERVICE_ACCOUNT not set - push notifications disabled');
    return;
  }

  try {
    const serviceAccount = JSON.parse(process.env.FIREBASE_SERVICE_ACCOUNT);
    initializeApp({ credential: cert(serviceAccount) });
    enabled = true;
    logger.info('Firebase Admin initialized');
  } catch (err) {
    logger.error('Firebase init failed: %s', err.message);
  }
};

const isEnabled = () => enabled;

const sendPush = async (tokens, { title, body, data }) => {
  const invalidTokens = [];

  if (!enabled || !tokens.length) {
    return { invalidTokens };
  }

  const response = await getMessaging().sendEachForMulticast({
    tokens,
    notification: { title, body },
    data,
  });

  response.responses.forEach((resp, index) => {
    if (!resp.success) {
      const code = resp.error && resp.error.code;
      if (
        code === 'messaging/registration-token-not-registered' ||
        code === 'messaging/invalid-registration-token'
      ) {
        invalidTokens.push(tokens[index]);
      }
    }
  });

  return { invalidTokens };
};

module.exports = {
  initFirebase,
  isEnabled,
  sendPush,
};
