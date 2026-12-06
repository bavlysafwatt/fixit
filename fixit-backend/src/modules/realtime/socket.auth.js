const jwt = require('jsonwebtoken');

const authenticateSocket = (socket, next) => {
  const token = socket.handshake.auth && socket.handshake.auth.token;

  if (!token) {
    return next(new Error('UNAUTHORIZED'));
  }

  try {
    const decoded = jwt.verify(token, process.env.JWT_SECRET, {
      algorithms: ['HS256'],
    });

    socket.user = {
      userId: decoded.sub,
      role: decoded.role,
      sessionId: decoded.sid,
      exp: decoded.exp,
    };

    next();
  } catch (err) {
    next(new Error('UNAUTHORIZED'));
  }
};

module.exports = authenticateSocket;
