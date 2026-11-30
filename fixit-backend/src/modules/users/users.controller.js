const catchAsync = require('../../shared/catchAsync');
const { AppError } = require('../../shared/error');
const userService = require('./users.service');

const getMe = catchAsync(async (req, res) => {
  const user = await userService.getUserById(req.user.userId);
  if (!user) {
    throw new AppError('User not found', 404, 'NOT_FOUND');
  }
  res.json({ data: { user: user.toJSON() } });
});

const updateMe = catchAsync(async (req, res) => {
  const user = await userService.updateUser(req.user.userId, req.body);
  if (!user) {
    throw new AppError('User not found', 404, 'NOT_FOUND');
  }
  res.json({ data: { user: user.toJSON() } });
});

const addAddress = catchAsync(async (req, res) => {
  const user = await userService.addAddress(req.user.userId, req.body);
  if (!user) {
    throw new AppError('User not found', 404, 'NOT_FOUND');
  }
  res.status(201).json({ data: { addresses: user.savedAddresses } });
});

const updateAddress = catchAsync(async (req, res) => {
  const user = await userService.updateAddress(req.user.userId, req.params.id, req.body);
  if (!user) {
    throw new AppError('User not found', 404, 'NOT_FOUND');
  }
  res.json({ data: { addresses: user.savedAddresses } });
});

const deleteAddress = catchAsync(async (req, res) => {
  const user = await userService.deleteAddress(req.user.userId, req.params.id);
  if (!user) {
    throw new AppError('User not found', 404, 'NOT_FOUND');
  }
  res.status(204).send();
});

const setupTechnicianProfile = catchAsync(async (req, res) => {
  const user = await userService.setupTechnicianProfile(req.user.userId, req.body);
  if (!user) {
    throw new AppError('User not found', 404, 'NOT_FOUND');
  }
  res.json({ data: { technicianProfile: user.technicianProfile } });
});

const updateTechnicianAvailability = catchAsync(async (req, res) => {
  const user = await userService.updateTechnicianAvailability(
    req.user.userId,
    req.body.isAvailable
  );
  if (!user) {
    throw new AppError('User not found', 404, 'NOT_FOUND');
  }
  res.json({ data: { technicianProfile: user.technicianProfile } });
});

module.exports = {
  getMe,
  updateMe,
  addAddress,
  updateAddress,
  deleteAddress,
  setupTechnicianProfile,
  updateTechnicianAvailability,
};
