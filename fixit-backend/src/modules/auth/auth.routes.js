const express = require('express');
const { authenticate } = require('../../shared/middleware/auth.middleware');
const validate = require('../../shared/middleware/validate.middleware');
const {
  registerSchema,
  loginSchema,
  refreshSchema,
  logoutSchema,
  fcmTokenSchema,
} = require('./auth.schemas');
const {
  register,
  login,
  refresh,
  logout,
  setFcmToken,
} = require('./auth.controller');

const router = express.Router();

router.post('/register', validate(registerSchema), register);
router.post('/login', validate(loginSchema), login);
router.post('/refresh', validate(refreshSchema), refresh);
router.post('/logout', authenticate, validate(logoutSchema), logout);
router.post('/fcm-token', authenticate, validate(fcmTokenSchema), setFcmToken);

module.exports = router;
