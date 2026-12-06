const Message = require('./message.model');
const Job = require('../jobs/job.model');
const { AppError } = require('../../shared/error');
const { publishMessageEvent } = require('../../shared/eventBus');

const sendMessage = async (jobId, senderId, { text, clientMessageId }) => {
  try {
    const job = await Job.findById(jobId);
    if (!job) {
      throw new AppError('Job not found', 404, 'NOT_FOUND');
    }

    // Check if sender is a participant
    const isCustomer = job.customerId.toString() === senderId.toString();
    const isTechnician = job.technicianId && job.technicianId.toString() === senderId.toString();

    if (!isCustomer && !isTechnician) {
      throw new AppError('Job not found', 404, 'NOT_FOUND');
    }

    const hasTechnician = !!job.technicianId;
    const writableStates = ['ACCEPTED', 'ON_THE_WAY', 'IN_PROGRESS'];
    const isWritable = writableStates.includes(job.status);

    // No assigned technician - chat is closed
    if (!hasTechnician) {
      throw new AppError('Chat is closed, no technician assigned', 409, 'CHAT_CLOSED');
    }

    // Not in a writable state - read-only after COMPLETED or CANCELLED
    if (!isWritable) {
      throw new AppError('Chat is closed, job is not in a writable state', 409, 'CHAT_CLOSED');
    }

    // Check idempotency - existing message with same clientMessageId
    const existing = await Message.findOne({
      jobId,
      senderId,
      clientMessageId,
    });

    if (existing) {
      return { message: existing, isRetry: true };
    }

    // Increment chatRevision
    job.chatRevision = (job.chatRevision || 0) + 1;
    await job.save();

    // Create message
    const message = await Message.create({
      jobId,
      senderId,
      text,
      clientMessageId,
      createdAt: new Date(),
    });

    // Publish event after sendMessage (best effort)
    try {
      const recipientId = isCustomer ? job.technicianId : job.customerId;

      publishMessageEvent({
        jobId: job.id,
        recipientId: recipientId ? recipientId.toString() : null,
        message: {
          id: message.id,
          jobId: job.id,
          senderId: senderId.toString(),
          text: message.text,
          clientMessageId: message.clientMessageId,
          createdAt: message.createdAt,
        },
      });
    } catch (err) {
      console.error('publishMessageEvent error:', err);
    }

    return { message, isRetry: false };
  } catch (err) {
    console.error('sendMessage error:', err);
    throw err;
  }
};

const getMessages = async (jobId, userId, { before, limit }) => {
  const job = await Job.findById(jobId);
  if (!job) {
    throw new AppError('Job not found', 404, 'NOT_FOUND');
  }

  const isCustomer = job.customerId.toString() === userId.toString();
  const isTechnician = job.technicianId && job.technicianId.toString() === userId.toString();

  if (!isCustomer && !isTechnician) {
    throw new AppError('Job not found', 404, 'NOT_FOUND');
  }

  const hasTechnician = !!job.technicianId;

  // No assigned technician - empty history
  if (!hasTechnician) {
    return { messages: [], hasMore: false };
  }

  // Build query
  const filter = { jobId };
  if (before) {
    // Cursor must belong to that job
    const beforeMessage = await Message.findById(before);
    if (!beforeMessage || beforeMessage.jobId.toString() !== jobId.toString()) {
      throw new AppError('Invalid cursor', 400, 'VALIDATION_ERROR');
    }
    filter._id = { $lt: before };
  }

  const limitNum = Math.min(Math.max(parseInt(limit, 10) || 30, 1), 50);

  const messages = await Message.find(filter)
    .sort({ _id: -1 })
    .limit(limitNum + 1);

  const hasMore = messages.length > limitNum;
  const items = hasMore ? messages.slice(0, limitNum) : messages;

  return {
    messages: items.map((m) => ({
      id: m.id,
      jobId: m.jobId.toString(),
      senderId: m.senderId.toString(),
      text: m.text,
      clientMessageId: m.clientMessageId,
      createdAt: m.createdAt,
    })),
    hasMore,
  };
};

module.exports = {
  sendMessage,
  getMessages,
};
