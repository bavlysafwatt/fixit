const express = require('express');
const { authenticate, requireRole } = require('../../shared/middleware/auth.middleware');
const validate = require('../../shared/middleware/validate.middleware');
const { updateMeSchema } = require('./users.schemas');
const { addressSchema, updateAddressSchema, deleteAddressSchema } = require('./address.schemas');
const { technicianProfileSchema, availabilitySchema } = require('./technician.schemas');
const {
  getMe,
  updateMe,
  addAddress,
  updateAddress,
  deleteAddress,
  setupTechnicianProfile,
  updateTechnicianAvailability,
} = require('./users.controller');

const router = express.Router();

router.get('/me', authenticate, getMe);
router.patch('/me', authenticate, validate(updateMeSchema), updateMe);

// Addresses (customer only)
router.post('/me/addresses', authenticate, requireRole('CUSTOMER'), validate(addressSchema), addAddress);
router.patch('/me/addresses/:id', authenticate, requireRole('CUSTOMER'), validate(updateAddressSchema), updateAddress);
router.delete('/me/addresses/:id', authenticate, requireRole('CUSTOMER'), validate(deleteAddressSchema), deleteAddress);

// Technician profile (technician only)
router.put('/technicians/me', authenticate, requireRole('TECHNICIAN'), validate(technicianProfileSchema), setupTechnicianProfile);
router.patch(
  '/technicians/me/availability',
  authenticate,
  requireRole('TECHNICIAN'),
  validate(availabilitySchema),
  updateTechnicianAvailability
);

module.exports = router;
