const express = require('express');
const { authenticate } = require('../../shared/middleware/auth.middleware');
const validate = require('../../shared/middleware/validate.middleware');
const { updateMeSchema } = require('./users.schemas');
const { getMe, updateMe } = require('./users.controller');

const router = express.Router();

router.get('/me', authenticate, getMe);
router.patch('/me', authenticate, validate(updateMeSchema), updateMe);

module.exports = router;
