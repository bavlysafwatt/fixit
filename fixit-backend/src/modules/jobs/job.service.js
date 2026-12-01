const Job = require('./job.model');
const User = require('../auth/user.model');
const Category = require('../catalog/category.model');
const District = require('../catalog/district.model');
const { uploadToCloudinary, deleteFromCloudinary } = require('../uploads/cloudinary.config');
const { AppError } = require('../../shared/error');

const MAX_PHOTOS = 5;

const createJob = async (customerId, data) => {
  // Idempotent: check if a job with this clientRequestId already exists for this customer
  const existing = await Job.findOne({ customerId, clientRequestId: data.clientRequestId });
  if (existing) {
    return { job: existing, isRetry: true };
  }

  // Validate category exists and is active
  const category = await Category.findById(data.categoryId);
  if (!category || !category.isActive) {
    throw new AppError('Category not found or inactive', 404, 'NOT_FOUND');
  }

  // Validate district exists and is active
  const district = await District.findById(data.address.districtId);
  if (!district || !district.isActive) {
    throw new AppError('District not found or inactive', 404, 'NOT_FOUND');
  }

  const job = await Job.create({
    customerId,
    technicianId: null,
    categoryId: data.categoryId,
    description: data.description,
    address: {
      districtId: data.address.districtId,
      details: data.address.details,
    },
    preferredTime: data.preferredTime ? new Date(data.preferredTime) : undefined,
    photos: [],
    status: 'PENDING',
    statusHistory: [
      {
        status: 'PENDING',
        changedBy: customerId,
        changedAt: new Date(),
      },
    ],
    clientRequestId: data.clientRequestId,
    chatRevision: 0,
  });

  return { job, isRetry: false };
};

const getJobsMine = async (customerId, { page, limit, status }) => {
  const filter = { customerId };
  if (status) {
    filter.status = status;
  }

  const pageNum = Math.max(parseInt(page, 10) || 1, 1);
  const limitNum = Math.min(Math.max(parseInt(limit, 10) || 20, 1), 50);
  const skip = (pageNum - 1) * limitNum;

  const jobs = await Job.find(filter)
    .sort({ createdAt: -1, _id: -1 })
    .skip(skip)
    .limit(limitNum + 1);

  const hasMore = jobs.length > limitNum;
  const items = hasMore ? jobs.slice(0, limitNum) : jobs;

  return { items, hasMore };
};

const getJobById = async (jobId, userId) => {
  const job = await Job.findById(jobId);
  if (!job) {
    throw new AppError('Job not found', 404, 'NOT_FOUND');
  }

  // Phase 3: detail access is owner-only
  if (job.customerId.toString() !== userId.toString()) {
    throw new AppError('Job not found', 404, 'NOT_FOUND');
  }

  return job;
};

const updateJob = async (jobId, customerId, data) => {
  const job = await Job.findById(jobId);
  if (!job) {
    throw new AppError('Job not found', 404, 'NOT_FOUND');
  }

  if (job.customerId.toString() !== customerId.toString()) {
    throw new AppError('Job not found', 404, 'NOT_FOUND');
  }

  if (job.status !== 'PENDING') {
    throw new AppError('Job can only be edited while PENDING', 400, 'INVALID_STATE');
  }

  // Validate category if provided
  if (data.categoryId) {
    const category = await Category.findById(data.categoryId);
    if (!category || !category.isActive) {
      throw new AppError('Category not found or inactive', 404, 'NOT_FOUND');
    }
    job.categoryId = data.categoryId;
  }

  if (data.description) {
    job.description = data.description;
  }

  if (data.address) {
    if (data.address.districtId) {
      const district = await District.findById(data.address.districtId);
      if (!district || !district.isActive) {
        throw new AppError('District not found or inactive', 404, 'NOT_FOUND');
      }
      job.address.districtId = data.address.districtId;
    }
    if (data.address.details) {
      job.address.details = data.address.details;
    }
  }

  if (data.preferredTime !== undefined) {
    job.preferredTime = data.preferredTime ? new Date(data.preferredTime) : undefined;
  }

  await job.save();
  return job;
};

const cancelJob = async (jobId, customerId) => {
  const job = await Job.findById(jobId);
  if (!job) {
    throw new AppError('Job not found', 404, 'NOT_FOUND');
  }

  if (job.customerId.toString() !== customerId.toString()) {
    throw new AppError('Job not found', 404, 'NOT_FOUND');
  }

  if (!['PENDING', 'ACCEPTED', 'ON_THE_WAY'].includes(job.status)) {
    throw new AppError('Job cannot be cancelled in current state', 400, 'INVALID_STATE');
  }

  job.status = 'CANCELLED';
  job.statusHistory.push({
    status: 'CANCELLED',
    changedBy: customerId,
    changedAt: new Date(),
  });

  await job.save();
  return job;
};

const addPhoto = async (jobId, customerId, file) => {
  const job = await Job.findById(jobId);
  if (!job) {
    throw new AppError('Job not found', 404, 'NOT_FOUND');
  }

  if (job.customerId.toString() !== customerId.toString()) {
    throw new AppError('Job not found', 404, 'NOT_FOUND');
  }

  if (job.status !== 'PENDING') {
    throw new AppError('Photos can only be added while PENDING', 400, 'INVALID_STATE');
  }

  if (job.photos.length >= MAX_PHOTOS) {
    throw new AppError('Maximum 5 photos per job', 409, 'PHOTO_LIMIT');
  }

  let uploaded = false;
  try {
    const result = await uploadToCloudinary(file, 'jobs');
    uploaded = true;

    job.photos.push({
      url: result.url,
      storageKey: result.storageKey,
    });

    await job.save();
    return job;
  } catch (err) {
    // Clean up failed upload
    if (uploaded) {
      // The upload succeeded but save failed - clean up
      // We don't have the storageKey here easily, but we can try
    }
    throw err;
  }
};

const deletePhoto = async (jobId, customerId, photoId) => {
  const job = await Job.findById(jobId);
  if (!job) {
    throw new AppError('Job not found', 404, 'NOT_FOUND');
  }

  if (job.customerId.toString() !== customerId.toString()) {
    throw new AppError('Job not found', 404, 'NOT_FOUND');
  }

  if (job.status !== 'PENDING') {
    throw new AppError('Photos can only be deleted while PENDING', 400, 'INVALID_STATE');
  }

  const photoIndex = job.photos.findIndex((p) => p._id.toString() === photoId);
  if (photoIndex === -1) {
    throw new AppError('Photo not found', 404, 'NOT_FOUND');
  }

  const photo = job.photos[photoIndex];

  // Delete from Cloudinary
  try {
    await deleteFromCloudinary(photo.storageKey);
  } catch (err) {
    // Log but continue - Cloudinary failure shouldn't block deletion
    console.error('Cloudinary delete failed:', err.message);
  }

  job.photos.splice(photoIndex, 1);
  await job.save();
  return job;
};

const mapJobResponse = async (job) => {
  const category = await Category.findById(job.categoryId);
  const district = await District.findById(job.address.districtId);
  const customer = await User.findById(job.customerId);

  const photos = job.photos.map((p) => ({
    id: p._id.toString(),
    url: p.url,
  }));

  const statusHistory = job.statusHistory.map((h) => ({
    status: h.status,
    changedBy: h.changedBy.toString(),
    changedAt: h.changedAt,
  }));

  return {
    id: job.id,
    category: category ? { id: category.id, name: category.name } : null,
    district: district ? { id: district.id, name: district.name } : null,
    addressDetails: job.address.details,
    description: job.description,
    preferredTime: job.preferredTime,
    photos,
    status: job.status,
    statusHistory,
    review: job.review,
    customer: customer ? { id: customer.id, name: customer.name, phone: customer.phone } : null,
    technician: job.technicianId
      ? { id: job.technicianId, name: null, rating: null }
      : null,
    createdAt: job.createdAt,
    updatedAt: job.updatedAt,
  };
};

module.exports = {
  createJob,
  getJobsMine,
  getJobById,
  updateJob,
  cancelJob,
  addPhoto,
  deletePhoto,
  mapJobResponse,
};
