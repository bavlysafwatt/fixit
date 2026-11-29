const { z } = require('zod');

const e164Phone = z
  .string({ required_error: 'Phone is required' })
  .trim()
  .regex(/^\+[1-9]\d{1,14}$/, 'Phone must be in E.164 format (e.g. +201234567890)');

const registerSchema = z
  .object({
    name: z
      .string({ required_error: 'Name is required' })
      .trim()
      .min(2, 'Name must be at least 2 characters')
      .max(60, 'Name must be at most 60 characters'),
    phone: e164Phone,
    password: z
      .string({ required_error: 'Password is required' })
      .min(8, 'Password must be at least 8 characters')
      .max(128, 'Password must be at most 128 characters'),
    role: z
      .enum(['CUSTOMER', 'TECHNICIAN'], {
        errorMap: (issue) => {
          if (issue.code === 'invalid_type') {
            return { message: 'Role is required' };
          }
          return { message: 'Role must be CUSTOMER or TECHNICIAN' };
        },
      }),
  })
  .strict();

const loginSchema = z
  .object({
    phone: e164Phone,
    password: z.string({ required_error: 'Password is required' }).min(1, 'Password is required'),
  })
  .strict();

const refreshSchema = z
  .object({
    refreshToken: z
      .string({ required_error: 'Refresh token is required' })
      .min(1, 'Refresh token is required'),
  })
  .strict();

const logoutSchema = z
  .object({
    refreshToken: z
      .string({ required_error: 'Refresh token is required' })
      .min(1, 'Refresh token is required'),
  })
  .strict();

const fcmTokenSchema = z
  .object({
    fcmToken: z
      .string({ required_error: 'FCM token is required' })
      .min(1, 'FCM token is required'),
  })
  .strict();

module.exports = {
  registerSchema,
  loginSchema,
  refreshSchema,
  logoutSchema,
  fcmTokenSchema,
};
