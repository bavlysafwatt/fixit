const {
  subscribeJobEvent,
  subscribeMessageEvent,
} = require('../../shared/eventBus');
const { initFirebase, sendPush } = require('./firebase');
const { getFcmTokensForUser, removeFcmToken } = require('../auth/auth.service');
const logger = require('../../shared/logger');

const notifyUser = async (userId, { title, body, data }) => {
  if (!userId) {
    return;
  }

  const tokens = await getFcmTokensForUser(userId);
  if (!tokens.length) {
    return;
  }

  const { invalidTokens } = await sendPush(tokens, { title, body, data });

  for (const token of invalidTokens) {
    await removeFcmToken(token);
  }
};

const initNotifications = () => {
  initFirebase();

  subscribeJobEvent(async ({ jobId, status, customerId, technicianId }) => {
    try {
      const data = { type: 'JOB_UPDATED', jobId: jobId.toString() };

      if (['ACCEPTED', 'ON_THE_WAY', 'IN_PROGRESS', 'COMPLETED'].includes(status)) {
        await notifyUser(customerId, {
          title: 'FixIt',
          body: 'Your job status was updated',
          data,
        });
      } else if (status === 'CANCELLED' && technicianId) {
        await notifyUser(technicianId, {
          title: 'FixIt',
          body: 'A job you accepted was cancelled',
          data,
        });
      }
    } catch (err) {
      logger.error('Job notification failed: %s', err.message);
    }
  });

  subscribeMessageEvent(async ({ jobId, recipientId }) => {
    try {
      await notifyUser(recipientId, {
        title: 'FixIt',
        body: 'You have a new message',
        data: { type: 'MESSAGE_NEW', jobId: jobId.toString() },
      });
    } catch (err) {
      logger.error('Message notification failed: %s', err.message);
    }
  });
};

module.exports = {
  initNotifications,
};
