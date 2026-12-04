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

const subscribeJobEvent = (handler) => {
  eventBus.on('job:updated', handler);
};

const subscribeMessageEvent = (handler) => {
  eventBus.on('message:new', handler);
};

module.exports = {
  eventBus,
  publishJobEvent,
  publishMessageEvent,
  subscribeJobEvent,
  subscribeMessageEvent,
};
