const { z } = require('zod');

const cityIdSchema = z.object({
  id: z.string({ required_error: 'City ID is required' }).regex(/^[0-9a-fA-F]{24}$/, 'Invalid city ID'),
});

module.exports = {
  cityIdSchema,
};
