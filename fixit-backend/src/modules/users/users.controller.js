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

module.exports = {
  getMe,
  updateMe,
};
