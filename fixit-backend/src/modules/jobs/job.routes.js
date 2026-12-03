const express = require('express');
const multer = require('multer');
const { authenticate, requireRole } = require('../../shared/middleware/auth.middleware');
const validate = require('../../shared/middleware/validate.middleware');
const {
  createJobSchema,
  updateJobSchema,
  jobIdSchema,
  jobListSchema,
  jobStatusSchema,
  reviewSchema,
} = require('./job.schemas');
const {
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
} = require('./job.controller');

// Multer: memory storage, 5 MB limit, single photo field
const upload = multer({
  storage: multer.memoryStorage(),
  limits: { fileSize: 1024 * 1024 * 5 },
});

// Photo file type validation (content-based, not declared type)
const photoFileFilter = (req, file, cb) => {
  const allowedMimes = ['image/jpeg', 'image/png', 'image/webp'];
  if (allowedMimes.includes(file.mimetype)) {
    cb(null, true);
  } else {
    cb(new Error('Only JPEG, PNG or WebP images are allowed'), false);
  }
};

const uploadSinglePhoto = (req, res, next) => {
  const uploadMiddleware = multer({
    storage: multer.memoryStorage(),
    limits: { fileSize: 1024 * 1024 * 5 },
    fileFilter: photoFileFilter,
  }).single('photo');

  uploadMiddleware(req, res, (err) => {
    if (err) {
      return next(err);
    }
    next();
  });
};

const router = express.Router();

router.post('/', authenticate, requireRole('CUSTOMER'), validate(createJobSchema), createJob);
router.get('/mine', authenticate, validate(jobListSchema), getJobsMine);
router.get('/available', authenticate, requireRole('TECHNICIAN'), validate(jobListSchema), getAvailableJobs);
router.get('/:id', authenticate, validate(jobIdSchema), getJobById);
router.patch('/:id', authenticate, requireRole('CUSTOMER'), validate(updateJobSchema), updateJob);
router.post('/:id/cancel', authenticate, requireRole('CUSTOMER'), cancelJob);
router.post('/:id/accept', authenticate, requireRole('TECHNICIAN'), acceptJob);
router.patch('/:id/status', authenticate, requireRole('TECHNICIAN'), validate(jobStatusSchema), updateJobStatus);
router.post('/:id/photos', authenticate, requireRole('CUSTOMER'), uploadSinglePhoto, addPhoto);
router.delete('/:id/photos/:photoId', authenticate, requireRole('CUSTOMER'), validate(jobIdSchema), deletePhoto);
router.post('/:id/review', authenticate, requireRole('CUSTOMER'), validate(reviewSchema), addReview);

module.exports = router;
