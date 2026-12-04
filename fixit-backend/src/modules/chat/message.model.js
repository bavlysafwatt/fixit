const mongoose = require('mongoose');

const messageSchema = new mongoose.Schema(
  {
    jobId: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'Job',
      required: true,
      index: true,
    },
    senderId: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'User',
      required: true,
    },
    text: { type: String, required: true, trim: true },
    clientMessageId: { type: String, required: true },
    createdAt: { type: Date, required: true, default: Date.now },
  },
  { _id: true, id: true, timestamps: false }
);

messageSchema.index({ jobId: 1, _id: -1 });
messageSchema.index({ jobId: 1, senderId: 1, clientMessageId: 1 }, { unique: true });

messageSchema.set('toJSON', {
  virtuals: true,
  transform: (doc, ret) => {
    ret.id = ret._id.toString();
    delete ret._id;
    delete ret.__v;
  },
});

module.exports = mongoose.model('Message', messageSchema);
