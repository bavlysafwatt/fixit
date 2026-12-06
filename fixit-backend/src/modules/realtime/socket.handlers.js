const JobService = require('../jobs/job.service');
const logger = require('../../shared/logger');

const userRoom = (userId) => `user:${userId}`;
const sessionRoom = (sessionId) => `session:${sessionId}`;
const jobRoom = (jobId) => `job:${jobId}`;

const handleConnection = (io, socket) => {
  const { userId, sessionId, exp } = socket.user;

  // Join private user and session rooms
  socket.join(userRoom(userId));
  socket.join(sessionRoom(sessionId));

  // Disconnect at token expiry; the app refreshes and reconnects
  const msUntilExpiry = exp * 1000 - Date.now();
  if (msUntilExpiry <= 0) {
    socket.disconnect(true);
    return;
  }

  const expiryTimer = setTimeout(() => socket.disconnect(true), msUntilExpiry);
  socket.on('disconnect', () => clearTimeout(expiryTimer));

  // Client joins a job room (participants only)
  socket.on('job:join', async (payload, ack) => {
    const jobId = payload && payload.jobId;

    try {
      const allowed = await JobService.isParticipant(jobId, userId);

      if (!allowed) {
        if (typeof ack === 'function') ack({ ok: false, error: 'FORBIDDEN' });
        return;
      }

      socket.join(jobRoom(jobId));
      if (typeof ack === 'function') ack({ ok: true });
    } catch (err) {
      logger.error('job:join failed: %s', err.message);
      if (typeof ack === 'function') ack({ ok: false, error: 'NOT_FOUND' });
    }
  });
};

module.exports = {
  handleConnection,
  userRoom,
  sessionRoom,
  jobRoom,
};
