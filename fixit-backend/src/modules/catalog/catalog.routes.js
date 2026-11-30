const express = require('express');
const { authenticate } = require('../../shared/middleware/auth.middleware');
const { cityIdSchema } = require('./catalog.schemas');
const validate = require('../../shared/middleware/validate.middleware');
const { getCities, getCategories, getDistricts } = require('./catalog.controller');

const router = express.Router();

router.get('/cities', authenticate, getCities);
router.get('/categories', authenticate, getCategories);
router.get('/cities/:id/districts', authenticate, validate(cityIdSchema), getDistricts);

module.exports = router;
