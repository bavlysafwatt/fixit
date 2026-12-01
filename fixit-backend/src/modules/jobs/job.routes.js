const express = require('express');
const multer = require('multer');
const { authenticate } = require('../../shared/middleware/auth.middleware');
const validate = require('../../shared/middleware/validate.middleware');
const { createJobSchema, updateJobSchema, jobIdSchema, jobListSchema } = require('./job.schemas');
const {
  createJob,
  getJobsMine,
  getJobById,
  updateJob,
  cancelJob,
  addPhoto,
  deletePhoto,
} = require('./job.controller');

const router = express.Router();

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

router.post('/', authenticate, validate(createJobSchema), createJob);
router.get('/mine', authenticate, validate(jobListSchema), getJobsMine);
router.get('/:id', authenticate, validate(jobIdSchema), getJobById);
router.patch('/:id', authenticate, validate(updateJobSchema), updateJob);
router.post('/:id/cancel', authenticate, cancelJob);
router.post('/:id/photos', authenticate, uploadSinglePhoto, addPhoto);
router.delete('/:id/photos/:photoId', authenticate, validate(jobIdSchema), deletePhoto);

module.exports = router;
