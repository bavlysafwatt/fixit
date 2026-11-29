const catchAsync = require('../../shared/catchAsync');
const authService = require('./auth.service');

const register = catchAsync(async (req, res) => {
  const result = await authService.register(req.body);
  res.status(201).json({ data: result });
});

const login = catchAsync(async (req, res) => {
  const { phone, password } = req.body;
  const result = await authService.login(phone, password);
  res.json({ data: result });
});

const refresh = catchAsync(async (req, res) => {
  const { refreshToken } = req.body;
  const result = await authService.refresh(refreshToken);
  res.json({ data: result });
});

const logout = catchAsync(async (req, res) => {
  const { refreshToken } = req.body;
  await authService.logout(refreshToken);
  res.status(204).send();
});

const setFcmToken = catchAsync(async (req, res) => {
  const { fcmToken } = req.body;
  await authService.setFcmToken(req.user.userId, req.user.sessionId, fcmToken);
  res.status(204).send();
});

module.exports = {
  register,
  login,
  refresh,
  logout,
  setFcmToken,
};
