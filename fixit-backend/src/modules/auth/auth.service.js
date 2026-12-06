const crypto = require('crypto');
const jwt = require('jsonwebtoken');
const argon2 = require('argon2');
const { AppError } = require('../../shared/error');
const { publishSessionLogout } = require('../../shared/eventBus');
const User = require('./user.model');
const RefreshToken = require('./refreshToken.model');

const generateAccessToken = (userId, role, sessionId) => {
  return jwt.sign(
    { sub: userId, role, sid: sessionId },
    process.env.JWT_SECRET,
    { algorithm: 'HS256', expiresIn: process.env.JWT_ACCESS_EXPIRY }
  );
};

const generateRefreshToken = () => crypto.randomBytes(32).toString('hex');

const hashToken = (token) => crypto.createHash('sha256').update(token).digest('hex');

const register = async (data) => {
  const existing = await User.findOne({ phone: data.phone });
  if (existing) {
    throw new AppError('Phone already taken', 409, 'PHONE_TAKEN');
  }

  const passwordHash = await argon2.hash(data.password);

  const user = await User.create({
    name: data.name,
    phone: data.phone,
    passwordHash,
    role: data.role,
  });

  const { accessToken, refreshToken } = await createSession(user._id, user.role);

  return {
    accessToken,
    refreshToken,
    user: user.toJSON(),
  };
};

const login = async (phone, password) => {
  const user = await User.findOne({ phone });
  if (!user) {
    throw new AppError('Invalid credentials', 401, 'INVALID_CREDENTIALS');
  }

  const isValid = await argon2.verify(user.passwordHash, password);
  if (!isValid) {
    throw new AppError('Invalid credentials', 401, 'INVALID_CREDENTIALS');
  }

  const { accessToken, refreshToken } = await createSession(user._id, user.role);

  return {
    accessToken,
    refreshToken,
    user: user.toJSON(),
  };
};

const refresh = async (refreshToken) => {
  const tokenHash = hashToken(refreshToken);

  const session = await RefreshToken.findOne({ tokenHash });
  if (!session) {
    throw new AppError('Invalid refresh token', 401, 'INVALID_CREDENTIALS');
  }

  if (session.expiresAt < new Date()) {
    throw new AppError('Refresh token expired', 401, 'INVALID_CREDENTIALS');
  }

  const userId = session.userId;
  const fcmToken = session.fcmToken;

  const newRefreshToken = generateRefreshToken();
  const newTokenHash = hashToken(newRefreshToken);
  const expiresAt = new Date(Date.now() + 30 * 24 * 60 * 60 * 1000);

  await RefreshToken.findOneAndUpdate(
    { _id: session._id },
    { tokenHash: newTokenHash, expiresAt },
    { new: true }
  );

  const user = await User.findById(userId);
  if (!user) {
    throw new AppError('User not found', 401, 'INVALID_CREDENTIALS');
  }

  const accessToken = generateAccessToken(user._id, user.role, session._id);

  return {
    accessToken,
    refreshToken: newRefreshToken,
  };
};

const logout = async (refreshToken) => {
  const tokenHash = hashToken(refreshToken);
  const session = await RefreshToken.findOneAndDelete({ tokenHash });

  if (session) {
    publishSessionLogout({ sessionId: session._id.toString() });
  }
};

const setFcmToken = async (userId, sessionId, fcmToken) => {
  await RefreshToken.updateMany(
    { userId, fcmToken, _id: { $ne: sessionId } },
    { fcmToken: undefined }
  );
  await RefreshToken.updateOne({ _id: sessionId, userId }, { fcmToken });
};

const getFcmTokensForUser = async (userId) => {
  const sessions = await RefreshToken.find({
    userId,
    fcmToken: { $exists: true, $nin: [null, ''] },
  }).select('fcmToken');

  return sessions.map((s) => s.fcmToken);
};

const removeFcmToken = async (fcmToken) => {
  await RefreshToken.updateMany({ fcmToken }, { $unset: { fcmToken: 1 } });
};

const createSession = async (userId, role) => {
  const refreshToken = generateRefreshToken();
  const tokenHash = hashToken(refreshToken);
  const expiresAt = new Date(Date.now() + 30 * 24 * 60 * 60 * 1000);

  const session = await RefreshToken.create({
    userId,
    tokenHash,
    expiresAt,
  });

  const accessToken = generateAccessToken(userId, role, session._id);

  return { accessToken, refreshToken };
};

module.exports = {
  register,
  login,
  refresh,
  logout,
  setFcmToken,
  getFcmTokensForUser,
  removeFcmToken,
};
