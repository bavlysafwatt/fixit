const { z } = require('zod');

const objectId = z
  .string({ required_error: 'Invalid ObjectId' })
  .regex(/^[0-9a-fA-F]{24}$/, 'Invalid ObjectId');

const uuid = z.string({ required_error: 'UUID is required' }).uuid('Invalid UUID');

const messageSchema = z
  .object({
    text: z
      .string({ required_error: 'Text is required' })
      .trim()
      .min(1, 'Message must be at least 1 character')
      .max(2000, 'Message must be at most 2000 characters'),
    clientMessageId: uuid,
  });

const messageListSchema = z
  .object({
    before: objectId.optional(),
    limit: z.string().optional().default('30'),
  });

module.exports = {
  messageSchema,
  messageListSchema,
};
