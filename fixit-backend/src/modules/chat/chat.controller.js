const catchAsync = require('../../shared/catchAsync');
const chatService = require('./chat.service');

const getMessages = catchAsync(async (req, res) => {
  const result = await chatService.getMessages(req.params.id, req.user.userId, {
    before: req.query.before,
    limit: req.query.limit,
  });
  res.json({ data: result.messages, hasMore: result.hasMore });
});

const sendMessage = catchAsync(async (req, res) => {
  const { text, clientMessageId } = req.body;
  const result = await chatService.sendMessage(
    req.params.id,
    req.user.userId,
    { text, clientMessageId }
  );
  const status = result.isRetry ? 200 : 201;
  res.status(status).json({
    data: {
      message: {
        id: result.message.id,
        jobId: result.message.jobId.toString(),
        senderId: result.message.senderId.toString(),
        text: result.message.text,
        clientMessageId: result.message.clientMessageId,
        createdAt: result.message.createdAt,
      },
      isRetry: result.isRetry,
    },
  });
});

module.exports = {
  getMessages,
  sendMessage,
};
