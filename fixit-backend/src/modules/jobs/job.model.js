const mongoose = require('mongoose');

const statusHistorySchema = new mongoose.Schema(
  {
    status: { type: String, required: true },
    changedBy: { type: mongoose.Schema.Types.ObjectId, required: true },
    changedAt: { type: Date, required: true, default: Date.now },
  },
  { _id: false }
);

const photoSchema = new mongoose.Schema(
  {
    url: { type: String, required: true },
    storageKey: { type: String, required: true },
  },
);

const jobSchema = new mongoose.Schema(
  {
    customerId: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'User',
      required: true,
      index: true,
    },
    technicianId: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'User',
      default: null,
      index: true,
    },
    categoryId: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'Category',
      required: true,
      index: true,
    },
    description: { type: String, required: true, trim: true },
    address: {
      districtId: { type: mongoose.Schema.Types.ObjectId, ref: 'District', required: true },
      details: { type: String, required: true, trim: true },
    },
    preferredTime: { type: Date },
    photos: [photoSchema],
    status: {
      type: String,
      enum: ['PENDING', 'ACCEPTED', 'ON_THE_WAY', 'IN_PROGRESS', 'COMPLETED', 'CANCELLED'],
      default: 'PENDING',
      index: true,
    },
    statusHistory: [statusHistorySchema],
    review: {
      rating: { type: Number, min: 1, max: 5 },
      comment: { type: String, trim: true, maxLength: 1000 },
      createdAt: { type: Date },
    },
    clientRequestId: { type: String, required: true, index: true },
    chatRevision: { type: Number, default: 0 },
  },
  { timestamps: true }
);

jobSchema.index({ customerId: 1, clientRequestId: 1 }, { unique: true });
jobSchema.index({ status: 1, categoryId: 1, 'address.districtId': 1 });
jobSchema.index({ technicianId: 1, createdAt: -1 }, { name: 'technician_createdAt_idx' });
jobSchema.index({ customerId: 1, createdAt: -1 }, { name: 'customer_createdAt_idx' });
jobSchema.index(
  { technicianId: 1 },
  {
    unique: true,
    partialFilterExpression: {
      status: { $in: ['ON_THE_WAY', 'IN_PROGRESS'] },
    },
    name: 'one_active_job',
  }
);

jobSchema.set('toJSON', {
  virtuals: true,
  transform: (doc, ret) => {
    ret.id = ret._id.toString();
    delete ret._id;
    delete ret.__v;
  },
});

module.exports = mongoose.model('Job', jobSchema);
