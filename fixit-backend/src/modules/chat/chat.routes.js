const express = require('express');
const { authenticate } = require('../../shared/middleware/auth.middleware');
const validate = require('../../shared/middleware/validate.middleware');
const { messageSchema, messageListSchema } = require('./chat.schemas');
const { getMessages, sendMessage } = require('./chat.controller');

const router = express.Router();

router.get(
  '/:id/messages',
  authenticate,
  validate(messageListSchema),
  getMessages
);
router.post(
  '/:id/messages',
  authenticate,
  validate(messageSchema),
  sendMessage
);

module.exports = router;
