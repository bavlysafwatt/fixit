const { z } = require('zod');

const addressSchema = z
  .object({
    label: z
      .string({ required_error: 'Label is required' })
      .trim()
      .min(1, 'Label must be at least 1 character')
      .max(40, 'Label must be at most 40 characters'),
    districtId: z
      .string({ required_error: 'District ID is required' })
      .regex(/^[0-9a-fA-F]{24}$/, 'Invalid district ID'),
    details: z
      .string({ required_error: 'Details is required' })
      .trim()
      .min(1, 'Details must be at least 1 character')
      .max(300, 'Details must be at most 300 characters'),
  })
  .strict();

const updateAddressSchema = z
  .object({
    id: z.string({ required_error: 'Address ID is required' }).regex(/^[0-9a-fA-F]{24}$/, 'Invalid address ID'),
    label: z.string().trim().min(1, 'Label must be at least 1 character').max(40, 'Label must be at most 40 characters').optional(),
    districtId: z.string().regex(/^[0-9a-fA-F]{24}$/, 'Invalid district ID').optional(),
    details: z.string().trim().min(1, 'Details must be at least 1 character').max(300, 'Details must be at most 300 characters').optional(),
  })
  .strict();

const deleteAddressSchema = z.object({
  id: z.string({ required_error: 'Address ID is required' }).regex(/^[0-9a-fA-F]{24}$/, 'Invalid address ID'),
});

module.exports = {
  addressSchema,
  updateAddressSchema,
  deleteAddressSchema,
};
