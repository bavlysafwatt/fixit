class AppError extends Error {
  constructor(message, statusCode, code, details) {
    super(message);
    this.statusCode = statusCode;
    this.status = String(statusCode).startsWith('4') ? 'fail' : 'error';
    this.isOperational = true;
    this.code = code || 'INTERNAL_ERROR';
    this.details = details || [];
    Error.captureStackTrace(this, this.constructor);
  }
}

const handleCastErrorDB = (err) => {
  const message = `Invalid ${err.path}: ${err.value}.`;
  return new AppError(message, 400, 'VALIDATION_ERROR');
};

const handleDuplicateFieldsDB = (err) => {
  const match = err.errmsg && err.errmsg.match(/(["'])(\\?.)*?\1/);
  const value = match ? match[0] : '';
  const message = `Duplicate field value: ${value}. Please use another value!`;
  return new AppError(message, 400, 'DUPLICATE_FIELD');
};

const handleValidationErrorDB = (err) => {
  const errors = Object.values(err.errors).map((el) => el.message);
  const message = `Invalid input data. ${errors.join('. ')}`;
  return new AppError(message, 400, 'VALIDATION_ERROR', errors);
};

const handleJWTError = () =>
  new AppError('Invalid token. Please log in again!', 401, 'INVALID_CREDENTIALS');

const handleJWTExpiredError = () =>
  new AppError('Your token has expired! Please log in again.', 401, 'INVALID_CREDENTIALS');

const handleMulterError = (err) => {
  if (err.code === 'LIMIT_FILE_SIZE') {
    return new AppError('File too large. Maximum size is 5 MB.', 413, 'FILE_TOO_LARGE');
  }
  return new AppError(err.message, 400, 'VALIDATION_ERROR');
};

const handleJsonSyntaxError = () =>
  new AppError('Invalid JSON in request body', 400, 'VALIDATION_ERROR');

const sendErrorDev = (err, req, res) => {
  if (req.originalUrl.startsWith('/api')) {
    return res.status(err.statusCode).json({
      error: {
        code: err.code,
        message: err.message,
        details: err.details,
        stack: err.stack,
      },
    });
  }

  return res.status(err.statusCode).render('error', {
    title: 'Something went wrong!',
    msg: err.message,
  });
};

const sendErrorProd = (err, req, res) => {
  if (req.originalUrl.startsWith('/api')) {
    if (err.isOperational) {
      return res.status(err.statusCode).json({
        error: {
          code: err.code,
          message: err.message,
          details: err.details,
        },
      });
    }

    console.error('ERROR 💥', err);
    return res.status(500).json({
      error: {
        code: 'INTERNAL_ERROR',
        message: 'Something went very wrong!',
        details: [],
      },
    });
  }

  if (err.isOperational) {
    return res.status(err.statusCode).render('error', {
      title: 'Something went wrong!',
      msg: err.message,
    });
  }

  console.error('ERROR 💥', err);
  return res.status(err.statusCode).render('error', {
    title: 'Something went wrong!',
    msg: 'Please try again later.',
  });
};

const errorHandler = (err, req, res, next) => {
  err.statusCode = err.statusCode || 500;
  err.status = err.status || 'error';
  err.code = err.code || 'INTERNAL_ERROR';
  err.details = err.details || [];

  let error = err;

  if (error.name === 'CastError') error = handleCastErrorDB(error);
  if (error.code === 11000) error = handleDuplicateFieldsDB(error);
  if (error.name === 'ValidationError') error = handleValidationErrorDB(error);
  if (error.name === 'JsonWebTokenError') error = handleJWTError();
  if (error.name === 'TokenExpiredError') error = handleJWTExpiredError();
  if (error.name === 'MulterError') error = handleMulterError(error);
  if (error.name === 'SyntaxError' && 'body' in error) error = handleJsonSyntaxError();

  const isDev = process.env.NODE_ENV === 'development';

  if (isDev) {
    return sendErrorDev(error, req, res);
  }

  return sendErrorProd(error, req, res);
};

module.exports = { AppError, errorHandler };
