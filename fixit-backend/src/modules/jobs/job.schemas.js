const { z } = require('zod');

const objectId = z
  .string({ required_error: 'Invalid ObjectId' })
  .regex(/^[0-9a-fA-F]{24}$/, 'Invalid ObjectId');

const uuid = z.string({ required_error: 'UUID is required' }).uuid('Invalid UUID');

const createJobSchema = z
  .object({
    categoryId: objectId,
    description: z
      .string({ required_error: 'Description is required' })
      .trim()
      .min(10, 'Description must be at least 10 characters')
      .max(2000, 'Description must be at most 2000 characters'),
    address: z.object({
      districtId: objectId,
      details: z
        .string({ required_error: 'Details is required' })
        .trim()
        .min(1, 'Details must be at least 1 character')
        .max(300, 'Details must be at most 300 characters'),
    }),
    preferredTime: z
      .string()
      .optional()
      .refine(
        (val) => {
          if (!val) return true;
          const d = new Date(val);
          return !isNaN(d.getTime()) && d > new Date();
        },
        { message: 'preferredTime must be a future ISO 8601 date with offset' }
      ),
    clientRequestId: uuid,
  })
  .strict();

const updateJobSchema = z
  .object({
    categoryId: objectId.optional(),
    description: z
      .string()
      .trim()
      .min(10, 'Description must be at least 10 characters')
      .max(2000, 'Description must be at most 2000 characters')
      .optional(),
    address: z
      .object({
        districtId: objectId,
        details: z
          .string()
          .trim()
          .min(1, 'Details must be at least 1 character')
          .max(300, 'Details must be at most 300 characters'),
      })
      .optional(),
    preferredTime: z
      .string()
      .optional()
      .refine(
        (val) => {
          if (!val) return true;
          const d = new Date(val);
          return !isNaN(d.getTime()) && d > new Date();
        },
        { message: 'preferredTime must be a future ISO 8601 date with offset' }
      ),
  })
  .strict();

const jobIdSchema = z.object({
  id: z.string({ required_error: 'Job ID is required' }).regex(/^[0-9a-fA-F]{24}$/, 'Invalid job ID'),
});

const jobListSchema = z.object({
  page: z.string().optional().default('1'),
  limit: z.string().optional().default('20'),
  status: z.enum(['PENDING', 'ACCEPTED', 'ON_THE_WAY', 'IN_PROGRESS', 'COMPLETED', 'CANCELLED']).optional(),
});

const jobStatusSchema = z.object({
  status: z.enum(['ON_THE_WAY', 'IN_PROGRESS', 'COMPLETED'], {
    errorMap: () => ({ message: 'Status must be ON_THE_WAY, IN_PROGRESS, or COMPLETED' }),
  }),
});

const reviewSchema = z
  .object({
    rating: z
      .number({ required_error: 'Rating is required' })
      .min(1, 'Rating must be at least 1')
      .max(5, 'Rating must be at most 5'),
    comment: z
      .string()
      .trim()
      .max(1000, 'Review comment must be at most 1000 characters')
      .optional(),
  });

module.exports = {
  createJobSchema,
  updateJobSchema,
  jobIdSchema,
  jobListSchema,
  jobStatusSchema,
  reviewSchema,
};
