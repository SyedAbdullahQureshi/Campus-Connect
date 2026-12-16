import session from 'express-session';
import dotenv from 'dotenv';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
for (const p of [
  path.resolve(process.cwd(), 'backend', '.env'),
  path.resolve(process.cwd(), '.env'),
  path.resolve(__dirname, '../../.env'),
]) {
  dotenv.config({ path: p });
}

/**
 * Shared session middleware. Used by the Express app and reused by the Socket.IO
 * server so that socket connections share the same authentication session.
 *
 * NOTE: The default MemoryStore is fine for development. For production, swap in
 * a durable store (connect-redis, connect-mysql, etc.) so sessions survive
 * restarts and work across multiple processes.
 */
export const sessionMiddleware = session({
  name: 'connect.sid',
  secret: process.env.SESSION_SECRET || 'dev-only-secret-change-me',
  resave: false,
  saveUninitialized: false,
  cookie: {
    httpOnly: true,
    sameSite: 'lax',
    secure: process.env.NODE_ENV === 'production',
    maxAge: 1000 * 60 * 60 * 24, // 1 day
  },
});
