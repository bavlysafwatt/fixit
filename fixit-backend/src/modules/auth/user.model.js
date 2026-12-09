const mongoose = require('mongoose');

const userSchema = new mongoose.Schema(
  {
    name: { type: String, required: true, trim: true },
    phone: { type: String, required: true, unique: true, trim: true },
    passwordHash: { type: String, required: true },
    role: {
      type: String,
      enum: ['CUSTOMER', 'TECHNICIAN'],
      required: true,
    },
    savedAddresses: [
      {
        label: String,
        district: { type: mongoose.Schema.Types.ObjectId, ref: 'District' },
        details: String,
      },
    ],
    technicianProfile: {
      categoryIds: [{ type: mongoose.Schema.Types.ObjectId }],
      districtIds: [{ type: mongoose.Schema.Types.ObjectId }],
      isAvailable: Boolean,
    },
    acceptRevision: { type: Number, default: 0 },
  },
  { timestamps: true }
);

userSchema.pre(/^find/, function () {
  this.populate({
    path: 'savedAddresses.district',
    select: 'name cityId',
  });
});

userSchema.set('toJSON', {
  virtuals: true,
  transform: (doc, ret) => {
    ret.id = ret._id.toString();
    delete ret._id;
    delete ret.passwordHash;
    delete ret.__v;
  },
});

module.exports = mongoose.model('User', userSchema);
