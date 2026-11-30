const { z } = require('zod');

const technicianProfileSchema = z
  .object({
    categoryIds: z
      .array(z.string().regex(/^[0-9a-fA-F]{24}$/, 'Invalid category ID'))
      .min(1, 'At least one category is required')
      .refine(
        (ids) => new Set(ids).size === ids.length,
        'Duplicate categories are not allowed'
      ),
    districtIds: z
      .array(z.string().regex(/^[0-9a-fA-F]{24}$/, 'Invalid district ID'))
      .min(1, 'At least one district is required')
      .refine(
        (ids) => new Set(ids).size === ids.length,
        'Duplicate districts are not allowed'
      ),
  })
  .strict();

const availabilitySchema = z
  .object({
    isAvailable: z.boolean({ required_error: 'Availability is required' }),
  })
  .strict();

module.exports = {
  technicianProfileSchema,
  availabilitySchema,
};
