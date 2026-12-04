const { AppError } = require('../error');

const validate = (schema) => {
  return (req, res, next) => {
    const filter = {
      ...req.body,
      ...req.params,
      ...req.query,
    };

    const result = schema.safeParse(filter);

    if (!result.success) {
      const details = result.error.errors.map((err) => err.message);
      return next(new AppError(details.join(', '), 400, 'VALIDATION_ERROR', details));
    }

    req.body = result.data;
    next();
  };
};

module.exports = validate;
