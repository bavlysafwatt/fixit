const EventEmitter = require('events');

const eventBus = new EventEmitter();

// Max listeners to avoid warnings when many subscribers
eventBus.setMaxListeners(50);

const publishJobEvent = (payload) => {
  eventBus.emit('job:updated', payload);
};

const subscribeJobEvent = (handler) => {
  eventBus.on('job:updated', handler);
};

module.exports = {
  eventBus,
  publishJobEvent,
  subscribeJobEvent,
};
