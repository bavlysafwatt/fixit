const { Server } = require('socket.io');
const authenticateSocket = require('./socket.auth');
const { handleConnection, userRoom, sessionRoom, jobRoom } = require('./socket.handlers');
const {
  subscribeJobEvent,
  subscribeMessageEvent,
  subscribeSessionLogout,
} = require('../../shared/eventBus');
const logger = require('../../shared/logger');

let io = null;

const initRealtime = (httpServer) => {
  io = new Server(httpServer);

  io.use(authenticateSocket);

  io.on('connection', (socket) => handleConnection(io, socket));

  // Job updates go to the participants' user rooms
  subscribeJobEvent(({ jobId, status, customerId, technicianId }) => {
    const event = { jobId: jobId.toString(), status };

    for (const userId of [customerId, technicianId].filter(Boolean)) {
      io.to(userRoom(userId.toString())).emit('job:updated', event);
    }
  });

  // New messages go to the job room
  subscribeMessageEvent(({ jobId, message }) => {
    io.to(jobRoom(jobId.toString())).emit('message:new', message);
  });

  // Logout disconnects that session's sockets
  subscribeSessionLogout(({ sessionId }) => {
    io.in(sessionRoom(sessionId)).disconnectSockets(true);
  });

  logger.info('Real-time (Socket.IO) initialized');

  return io;
};

const getIO = () => io;

module.exports = {
  initRealtime,
  getIO,
};
