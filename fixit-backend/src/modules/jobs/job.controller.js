const catchAsync = require('../../shared/catchAsync');
const { AppError } = require('../../shared/error');
const jobService = require('./job.service');

const createJob = catchAsync(async (req, res) => {
  const result = await jobService.createJob(req.user.userId, req.body);
  const status = result.isRetry ? 200 : 201;
  const mapped = await jobService.mapJobResponse(result.job, 'full');
  res.status(status).json({ data: { job: mapped } });
});

const getJobsMine = catchAsync(async (req, res) => {
  const result = await jobService.getJobsMine(req.user.userId, {
    page: req.query.page,
    limit: req.query.limit,
    status: req.query.status,
  });
  const items = await Promise.all(result.items.map((job) => jobService.mapJobResponse(job, 'full')));
  res.json({ data: items, hasMore: result.hasMore });
});

const getJobById = catchAsync(async (req, res) => {
  const { job, view } = await jobService.getJobById(req.params.id, req.user.userId, req.user.role);
  const mapped = await jobService.mapJobResponse(job, view);
  res.json({ data: { job: mapped } });
});

const updateJob = catchAsync(async (req, res) => {
  const job = await jobService.updateJob(req.params.id, req.user.userId, req.body);
  const mapped = await jobService.mapJobResponse(job, 'full');
  res.json({ data: { job: mapped } });
});

const cancelJob = catchAsync(async (req, res) => {
  const job = await jobService.cancelJob(req.params.id, req.user.userId);
  const mapped = await jobService.mapJobResponse(job, 'full');
  res.json({ data: { job: mapped } });
});

const addPhoto = catchAsync(async (req, res) => {
  if (!req.file) {
    throw new AppError('No photo file provided', 400, 'VALIDATION_ERROR');
  }
  const job = await jobService.addPhoto(req.params.id, req.user.userId, req.file);
  const mapped = await jobService.mapJobResponse(job, 'full');
  res.json({ data: { job: mapped } });
});

const deletePhoto = catchAsync(async (req, res) => {
  const job = await jobService.deletePhoto(req.params.id, req.user.userId, req.params.photoId);
  const mapped = await jobService.mapJobResponse(job, 'full');
  res.json({ data: { job: mapped } });
});

const getAvailableJobs = catchAsync(async (req, res) => {
  const result = await jobService.getAvailableJobs(req.user.userId, {
    page: req.query.page,
    limit: req.query.limit,
  });
  const items = await Promise.all(
    result.items.map((job) => jobService.mapJobResponse(job, 'limited'))
  );
  res.json({ data: items, hasMore: result.hasMore });
});

const acceptJob = catchAsync(async (req, res) => {
  const job = await jobService.acceptJob(req.params.id, req.user.userId);
  const mapped = await jobService.mapJobResponse(job, 'full');
  res.json({ data: { job: mapped } });
});

const updateJobStatus = catchAsync(async (req, res) => {
  const { status } = req.body;
  const job = await jobService.updateJobStatus(req.params.id, req.user.userId, status);
  const mapped = await jobService.mapJobResponse(job, 'full');
  res.json({ data: { job: mapped } });
});

const addReview = catchAsync(async (req, res) => {
  const { rating, comment } = req.body;
  const job = await jobService.addReview(req.params.id, req.user.userId, { rating, comment });
  const mapped = await jobService.mapJobResponse(job, 'full');
  res.json({ data: { job: mapped } });
});

module.exports = {
  createJob,
  getJobsMine,
  getJobById,
  updateJob,
  cancelJob,
  addPhoto,
  deletePhoto,
  getAvailableJobs,
  acceptJob,
  updateJobStatus,
  addReview,
};
