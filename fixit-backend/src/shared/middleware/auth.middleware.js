const jwt = require('jsonwebtoken');
const { AppError } = require('../error');

const authenticate = (req, res, next) => {
  const authHeader = req.headers.authorization || '';
  const token = authHeader.startsWith('Bearer ') ? authHeader.slice(7) : null;

  if (!token) {
    return next(new AppError('Unauthorized', 401, 'UNAUTHORIZED'));
  }

  try {
    const decoded = jwt.verify(token, process.env.JWT_SECRET, {
      algorithms: ['HS256'],
    });

    req.user = {
      userId: decoded.sub,
      role: decoded.role,
      sessionId: decoded.sid,
    };

    next();
  } catch (err) {
    if (err.name === 'TokenExpiredError') {
      return next(
        new AppError('Your token has expired! Please log in again.', 401, 'INVALID_CREDENTIALS')
      );
    }
    return next(new AppError('Invalid token. Please log in again!', 401, 'INVALID_CREDENTIALS'));
  }
};

const requireRole = (role) => (req, res, next) => {
  if (!req.user) {
    return next(new AppError('Unauthorized, please log in.', 401, 'UNAUTHORIZED'));
  }
  if (req.user.role !== role) {
    return next(new AppError('You are not authorized to access this resource.', 403, 'FORBIDDEN_ROLE'));
  }
  next();
};

module.exports = { authenticate, requireRole };
