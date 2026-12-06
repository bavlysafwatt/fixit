const EventEmitter = require('events');

const eventBus = new EventEmitter();

// Max listeners to avoid warnings when many subscribers
eventBus.setMaxListeners(50);

const publishJobEvent = (payload) => {
  eventBus.emit('job:updated', payload);
};

const publishMessageEvent = (payload) => {
  eventBus.emit('message:new', payload);
};

const publishSessionLogout = (payload) => {
  eventBus.emit('session:logout', payload);
};

const subscribeJobEvent = (handler) => {
  eventBus.on('job:updated', handler);
};

const subscribeMessageEvent = (handler) => {
  eventBus.on('message:new', handler);
};

const subscribeSessionLogout = (handler) => {
  eventBus.on('session:logout', handler);
};

module.exports = {
  eventBus,
  publishJobEvent,
  publishMessageEvent,
  publishSessionLogout,
  subscribeJobEvent,
  subscribeMessageEvent,
  subscribeSessionLogout,
};
