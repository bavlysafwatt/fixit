const dotenv = require('dotenv');
const { z } = require('zod');

dotenv.config();

const envSchema = z.object({
  NODE_ENV: z.enum(['development', 'production', 'test']).optional().default('development'),
  PORT: z.string().optional().default('3000'),
  MONGODB_URI: z.string().url('MONGODB_URI must be a valid MongoDB connection string'),
  JWT_SECRET: z.string().min(32, 'JWT_SECRET must be at least 32 characters'),
  JWT_ACCESS_EXPIRY: z.string().optional().default('15m'),
  REFRESH_TOKEN_EXPIRY: z.string().optional().default('30d'),
  CORS_ORIGIN: z.string().optional(),
});

const result = envSchema.safeParse(process.env);

if (!result.success) {
  console.error('Invalid environment variables:');
  console.error(result.error.flatten().fieldErrors);
  process.exit(1);
}

const env = result.data;
env.PORT = Number(env.PORT);

// Write validated values back to process.env so every module reads consistently.
Object.entries(env).forEach(([key, value]) => {
  if (value !== undefined) {
    process.env[key] = String(value);
  }
});

module.exports = env;
