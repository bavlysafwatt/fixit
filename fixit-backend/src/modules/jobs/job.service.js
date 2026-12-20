const mongoose = require('mongoose');
const Job = require('./job.model');
const User = require('../auth/user.model');
const Category = require('../catalog/category.model');
const District = require('../catalog/district.model');
const { uploadToCloudinary, deleteFromCloudinary } = require('../uploads/cloudinary.config');
const { AppError } = require('../../shared/error');
const { publishJobEvent } = require('../../shared/eventBus');

const MAX_PHOTOS = 5;

const ALLOWED_TECHNICIAN_TRANSITIONS = {
  ACCEPTED: 'ON_THE_WAY',
  ON_THE_WAY: 'IN_PROGRESS',
  IN_PROGRESS: 'COMPLETED',
};

const VALID_TECHNICIAN_STATUSES = Object.values(ALLOWED_TECHNICIAN_TRANSITIONS);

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

const getJobsMine = async (userId, { page, limit, status }) => {
  // Customers own jobs, technicians are assigned to them.
  const filter = {
    $or: [{ customerId: userId }, { technicianId: userId }],
  };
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

const getJobById = async (jobId, userId, userRole) => {
  const job = await Job.findById(jobId);
  if (!job) {
    throw new AppError('Job not found', 404, 'NOT_FOUND');
  }

  const isOwner = job.customerId.toString() === userId.toString();
  const isAssignedTech = job.technicianId && job.technicianId.toString() === userId.toString();

  // Customer (owner) - full view always
  if (isOwner) {
    return { job, view: 'full' };
  }

  // Assigned technician - full view
  if (isAssignedTech) {
    return { job, view: 'full' };
  }

  // Matching technician (not yet assigned) - limited view, only if job is PENDING
  if (userRole === 'TECHNICIAN' && job.status === 'PENDING') {
    const technician = await User.findById(userId);
    if (
      technician &&
      technician.role === 'TECHNICIAN' &&
      technician.technicianProfile &&
      technician.technicianProfile.categoryIds.some((c) => c.toString() === job.categoryId.toString()) &&
      technician.technicianProfile.districtIds.some((d) =>
        d.toString() === job.address.districtId.toString()
      )
    ) {
      return { job, view: 'limited' };
    }
  }

  // Outsider or non-matching technician - 404 (hides resource)
  throw new AppError('Job not found', 404, 'NOT_FOUND');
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

const getAvailableJobs = async (technicianId, { page, limit }) => {
  const technician = await User.findById(technicianId);
  if (!technician || technician.role !== 'TECHNICIAN') {
    throw new AppError('Technician not found', 404, 'NOT_FOUND');
  }

  const profile = technician.technicianProfile;
  if (!profile || !profile.isAvailable) {
    throw new AppError('Technician is unavailable right now', 403, 'TECHNICIAN_UNAVAILABLE');
  }

  if (!profile.categoryIds.length || !profile.districtIds.length) {
    throw new AppError('Technician profile incomplete, missing category or district information', 400, 'VALIDATION_ERROR');
  }

  const pageNum = Math.max(parseInt(page, 10) || 1, 1);
  const limitNum = Math.min(Math.max(parseInt(limit, 10) || 20, 1), 50);
  const skip = (pageNum - 1) * limitNum;

  const jobs = await Job.find({
    status: 'PENDING',
    categoryId: { $in: profile.categoryIds },
    'address.districtId': { $in: profile.districtIds },
    technicianId: null,
  })
    .sort({ createdAt: -1, _id: -1 })
    .skip(skip)
    .limit(limitNum + 1);

  const hasMore = jobs.length > limitNum;
  const items = hasMore ? jobs.slice(0, limitNum) : jobs;

  return { items, hasMore };
};

const acceptJob = async (jobId, technicianId) => {
  const session = await mongoose.startSession();

  let result;
  await session.withTransaction(async () => {
    // Step 1: Conditionally increment acceptRevision on the available technician and read the profile
    const technician = await User.findOneAndUpdate(
      {
        _id: technicianId,
        role: 'TECHNICIAN',
        'technicianProfile.isAvailable': true,
        'technicianProfile.categoryIds.0': { $exists: true },
        'technicianProfile.districtIds.0': { $exists: true },
      },
      { $inc: { 'acceptRevision': 1 } },
      { new: true, session }
    );

    if (!technician) {
      throw new AppError('Technician is unavailable or profile incomplete', 403, 'TECHNICIAN_UNAVAILABLE');
    }

    const profile = technician.technicianProfile;

    // Step 2: Update the job only if it is PENDING and matches
    const job = await Job.findOneAndUpdate(
      {
        _id: jobId,
        status: 'PENDING',
        categoryId: { $in: profile.categoryIds },
        'address.districtId': { $in: profile.districtIds },
        technicianId: null,
      },
      {
        $set: {
          technicianId,
          status: 'ACCEPTED',
        },
        $push: {
          statusHistory: {
            status: 'ACCEPTED',
            changedBy: technicianId,
            changedAt: new Date(),
          },
        },
      },
      { new: true, session }
    );

    if (!job) {
      throw new AppError('Job not available or already taken', 409, 'JOB_UNAVAILABLE');
    }

    result = { job, technician };
  });

  // Publish event only after commit
  publishJobEvent({
    jobId: result.job.id,
    status: result.job.status,
    customerId: result.job.customerId.toString(),
    technicianId: result.job.technicianId ? result.job.technicianId.toString() : null,
  });

  return result.job;
};

const updateJobStatus = async (jobId, technicianId, newStatus) => {
  if (!VALID_TECHNICIAN_STATUSES.includes(newStatus)) {
    throw new AppError('Invalid status, please provide a valid status', 400, 'INVALID_STATE');
  }

  const session = await mongoose.startSession();

  let result;
  await session.withTransaction(async () => {
    const job = await Job.findOne({
      _id: jobId,
      technicianId,
    }).session(session);

    if (!job) {
      throw new AppError('Job not found or not assigned to you', 404, 'NOT_FOUND');
    }

    const currentStatus = job.status;
    const allowedNext = ALLOWED_TECHNICIAN_TRANSITIONS[currentStatus];

    if (!allowedNext || allowedNext !== newStatus) {
      throw new AppError('Invalid status transition', 400, 'INVALID_STATE');
    }

    // Check active job constraint: technician can only have one ON_THE_WAY or IN_PROGRESS
    if (newStatus === 'ON_THE_WAY' || newStatus === 'IN_PROGRESS') {
      const activeJob = await Job.findOne({
        technicianId,
        status: { $in: ['ON_THE_WAY', 'IN_PROGRESS'] },
        _id: { $ne: jobId },
      }).session(session);

      if (activeJob) {
        throw new AppError('Technician already has an active job', 409, 'ACTIVE_JOB_EXISTS');
      }
    }

    job.status = newStatus;
    job.statusHistory.push({
      status: newStatus,
      changedBy: technicianId,
      changedAt: new Date(),
    });

    await job.save({ session });
    result = job;
  });

  // Publish event only after commit
  publishJobEvent({
    jobId: result.id,
    status: result.status,
    customerId: result.customerId.toString(),
    technicianId: result.technicianId ? result.technicianId.toString() : null,
  });

  return result;
};

const cancelJob = async (jobId, customerId) => {
  const session = await mongoose.startSession();

  let result;
  await session.withTransaction(async () => {
    const jobToCancel = await Job.findById(jobId).session(session);
    if (!jobToCancel || jobToCancel.customerId.toString() !== customerId.toString()) {
      throw new AppError('Job not found, or you are not the owner of this job', 404, 'NOT_FOUND');
    }

    if (!['PENDING', 'ACCEPTED', 'ON_THE_WAY'].includes(jobToCancel.status)) {
      throw new AppError('Job cannot be cancelled in current state', 400, 'INVALID_STATE');
    }

    jobToCancel.status = 'CANCELLED';
    jobToCancel.statusHistory.push({
      status: 'CANCELLED',
      changedBy: customerId,
      changedAt: new Date(),
    });

    await jobToCancel.save({ session });
    result = jobToCancel;
  });

  // Publish event only after commit
  publishJobEvent({
    jobId: result.id,
    status: result.status,
    customerId: result.customerId.toString(),
    technicianId: result.technicianId ? result.technicianId.toString() : null,
  });

  return result;
};

// Detect image type from magic bytes (content, not declared MIME type)
const detectImageType = (buffer) => {
  if (!buffer || buffer.length < 12) {
    return null;
  }

  if (buffer[0] === 0xff && buffer[1] === 0xd8 && buffer[2] === 0xff) {
    return 'image/jpeg';
  }

  if (buffer[0] === 0x89 && buffer[1] === 0x50 && buffer[2] === 0x4e && buffer[3] === 0x47) {
    return 'image/png';
  }

  if (buffer.toString('ascii', 0, 4) === 'RIFF' && buffer.toString('ascii', 8, 12) === 'WEBP') {
    return 'image/webp';
  }

  return null;
};

const addPhoto = async (jobId, customerId, file) => {
  const job = await Job.findById(jobId);
  if (!job) {
    throw new AppError('Job not found, or you are not the owner of this job', 404, 'NOT_FOUND');
  }

  if (job.customerId.toString() !== customerId.toString()) {
    throw new AppError('Job not found, or you are not the owner of this job', 404, 'NOT_FOUND');
  }

  if (job.status !== 'PENDING') {
    throw new AppError('Photos can only be added while PENDING', 400, 'INVALID_STATE');
  }

  if (job.photos.length >= MAX_PHOTOS) {
    throw new AppError('Maximum 5 photos per job', 409, 'PHOTO_LIMIT');
  }

  if (!detectImageType(file.buffer)) {
    throw new AppError('Only JPEG, PNG or WebP images are allowed', 400, 'VALIDATION_ERROR');
  }

  const result = await uploadToCloudinary(file, 'jobs');

  try {
    // Atomic count enforcement: only push if a 5th photo does not exist yet
    const updated = await Job.findOneAndUpdate(
      {
        _id: jobId,
        customerId,
        status: 'PENDING',
        'photos.4': { $exists: false },
      },
      { $push: { photos: { url: result.url, storageKey: result.storageKey } } },
      { new: true }
    );

    if (!updated) {
      throw new AppError('Maximum 5 photos per job', 409, 'PHOTO_LIMIT');
    }

    return updated;
  } catch (err) {
    // Clean up the uploaded file if the database update failed
    await deleteFromCloudinary(result.storageKey).catch(() => {});
    throw err;
  }
};

const deletePhoto = async (jobId, customerId, photoId) => {
  const job = await Job.findById(jobId);
  if (!job) {
    throw new AppError('Job not found, or you are not the owner of this job', 404, 'NOT_FOUND');
  }

  if (job.customerId.toString() !== customerId.toString()) {
    throw new AppError('Job not found, or you are not the owner of this job', 404, 'NOT_FOUND');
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
    console.error('Cloudinary delete failed:', err.message);
  }

  job.photos.splice(photoIndex, 1);
  await job.save();
  return job;
};

const mapJobResponse = async (job, view = 'full') => {
  const category = await Category.findById(job.categoryId);
  const district = await District.findById(job.address.districtId);

  const photos = job.photos.map((p) => ({
    id: p._id.toString(),
    url: p.url,
  }));

  const statusHistory = job.statusHistory.map((h) => ({
    status: h.status,
    changedBy: h.changedBy.toString(),
    changedAt: h.changedAt,
  }));

  const base = {
    id: job.id,
    category: category ? { id: category.id, name: category.name } : null,
    district: district
      ? { id: district.id, name: district.name, cityId: district.cityId.toString() }
      : null,
    description: job.description,
    preferredTime: job.preferredTime,
    photos,
    status: job.status,
    createdAt: job.createdAt,
    updatedAt: job.updatedAt,
  };

  if (view === 'limited') {
    return base;
  }

  const customer = await User.findById(job.customerId);

  let technician = null;
  if (job.technicianId) {
    const tech = await User.findById(job.technicianId);
    if (tech) {
      // Calculate rating from reviewed jobs
      const reviewedJobs = await Job.find({
        technicianId: job.technicianId,
        status: 'COMPLETED',
        'review.rating': { $exists: true },
      });
      const ratings = reviewedJobs.map((j) => j.review.rating);
      const average =
        ratings.length > 0 ? ratings.reduce((a, b) => a + b, 0) / ratings.length : null;
      const count = ratings.length;

      technician = {
        id: tech.id,
        name: tech.name,
        rating: { average, count },
      };
    }
  }

  return {
    ...base,
    addressDetails: job.address.details,
    statusHistory,
    review: job.review && job.review.rating != null ? job.review : undefined,
    customer: customer ? { id: customer.id, name: customer.name, phone: customer.phone } : null,
    technician,
  };
};

const addReview = async (jobId, customerId, { rating, comment }) => {
  const job = await Job.findById(jobId);
  if (!job) {
    throw new AppError('Job not found', 404, 'NOT_FOUND');
  }

  if (job.customerId.toString() !== customerId.toString()) {
    throw new AppError('Job not found', 404, 'NOT_FOUND');
  }

  if (job.status !== 'COMPLETED') {
    throw new AppError('Job must be completed before reviewing', 400, 'INVALID_STATE');
  }

  if (job.review && job.review.rating != null) {
    throw new AppError('Job already reviewed', 409, 'ALREADY_REVIEWED');
  }

  job.review = {
    rating,
    comment: comment || null,
    createdAt: new Date(),
  };

  await job.save();
  return job;
};

const isParticipant = async (jobId, userId) => {
  if (!mongoose.isValidObjectId(jobId)) {
    return false;
  }

  const job = await Job.findById(jobId);
  if (!job) {
    return false;
  }

  const isCustomer = job.customerId.toString() === userId.toString();
  const isTechnician = job.technicianId && job.technicianId.toString() === userId.toString();

  return isCustomer || isTechnician;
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
  getAvailableJobs,
  acceptJob,
  updateJobStatus,
  addReview,
  isParticipant,
};
