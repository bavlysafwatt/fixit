const { z } = require('zod');

const updateMeSchema = z
  .object({
    name: z
      .string({ error: 'Name is required' })
      .trim()
      .min(2, 'Name must be at least 2 characters')
      .max(60, 'Name must be at most 60 characters'),
  })
  .strict();

module.exports = {
  updateMeSchema,
};
