# Campus Connect | University portal

Campus Connect is a centralized, database-driven digital platform where **students**, **faculty members**, and **administrators** communicate, collaborate, share academic information, manage campus activities, and access university resources.

## Architecture and verification

The browser calls an Express API. Login and registration rotate the session ID.
HTTP and Socket.IO share a MySQL-backed session store. Public signup creates
students. Administrators provision staff accounts.

Use Node 24 and MySQL 8.4. Install the locked dependencies with
`npm ci --prefix backend`. Run `REQUIRE_MYSQL=1 npm test` against a disposable
MySQL instance. This makes database setup failures fatal. Set `DB_PUBLIC_KEY`
to a trusted MySQL public key file when required by the local driver. This
authenticates the password exchange only. Use a private, encrypted connection
for network deployments.

Production mode requires a random SESSION_SECRET with at least 32 characters,
HTTPS and a configured origin list for cross-origin access. The database user
needs permission to initialize the sessions table. Keep sample accounts and
seed data out of live environments. Review reset email delivery, backup
restoration and upload scanning before accepting real student information.

## ✨ Main Features

- **Three user roles** with distinct capabilities: Student, Faculty, Administrator.
- **Complete authentication system**: registration, login/logout, bcrypt password hashing, email validation, password reset workflow, role-based authorization, session management, duplicate-account prevention, and server-side validation.
- **Student & Faculty dashboards** with welcome message, profile summary, recent announcements, upcoming events, recent messages, study materials, quick navigation, and a notification center.
- **Campus announcements**: create/edit/delete, search, filter by category, pin important notices, authors and publication dates. Categories: Academic, Examination, Events, Administration, General Notices.
- **Student community**: discussion posts, comments, likes/unlikes, search, report inappropriate content, author info and timestamps.
- **Real-time chat** (Socket.IO): one-to-one messaging, conversation list, timestamps, online/offline indicators, message notifications, conversation history, and strict authorization (users can only access their own conversations).
- **Campus events**: upcoming events, descriptions, dates/locations, categories, registration with capacity limits, participant lists, search/filtering, and creation for authorized users.
- **Study materials**: upload, download, organize by subject, search, filter by department, uploader info, upload dates, and strict file type/size validation (Multer).
- **Notification system**: triggered by new announcements, new messages, upcoming events, community comments, and administrative updates. Dropdown + notification history page.
- **Admin panel**: totals (students, faculty, announcements, events), recent registrations, platform activity charts, user management, content moderation (reports), and department management.
- **Security**: bcrypt hashing, role-based access control, server-side validation, parameterized queries (SQL-injection prevention), XSS-safe rendering, CSRF protection (double-submit cookie), rate limiting, secure file uploads, environment-based secrets, and safe error handling.
- **Professional, responsive UI**: blue & white palette, modern cards, responsive sidebar, accessible contrast, loading/empty/success/error states throughout.

---

## 🧱 Technology Stack

**Frontend**
- HTML5, CSS3, Vanilla JavaScript
- Fetch API for backend communication
- Responsive design

**Backend**
- Node.js + Express.js (RESTful API)
- express-session (session authentication)
- bcryptjs (password hashing)
- Multer (file uploads)
- Socket.IO (real-time communication)
- dotenv (environment configuration)
- Helmet, express-rate-limit, cookie-parser (security)

**Database**
- MySQL 8.0+ (normalized, with foreign keys, unique constraints, indexes, and timestamps)

---

## 📋 Prerequisites

- **Node.js** >= 18
- **MySQL** 8.0+ (running and accessible)
- npm (comes with Node.js)

---

## 🛠️ Installation

```bash
# 1. Clone the repository
git clone <repo-url>
cd Campus-Connect

# 2. Install backend dependencies
npm run install:backend
#   (equivalent to: cd backend && npm install)

# 3. Configure environment variables
cp .env.example backend/.env
#   then edit backend/.env and set your MySQL credentials
```

### Database setup

Create a MySQL user/database (or use an existing one) matching your `backend/.env`:

```sql
CREATE DATABASE campus_connect CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER 'campus_connect'@'localhost' IDENTIFIED BY 'change_me';
GRANT ALL PRIVILEGES ON campus_connect.* TO 'campus_connect'@'localhost';
FLUSH PRIVILEGES;
```

Then initialize the schema and load seed data:

```bash
# Create all tables (database/schema.sql)
npm run db:init

# Load sample data (database/seed.sql)
npm run db:seed
```

### Environment configuration (`backend/.env`)

| Variable | Description |
|---|---|
| `PORT` | Server port (default `4000`) |
| `CLIENT_ORIGIN` | Public origin of the app |
| `DB_HOST`, `DB_PORT`, `DB_USER`, `DB_PASSWORD`, `DB_NAME` | MySQL connection details |
| `SESSION_SECRET` | Secret used to sign session cookies — **change it** |
| `CORS_ORIGINS` | Comma-separated allowed origins |
| `MAX_UPLOAD_MB` | Maximum file upload size in MB (default `25`) |

---

## 🚀 Starting the Server

```bash
# From the repo root (runs the backend, which also serves the frontend)
npm start
#   → http://localhost:4000
```

Development mode (auto-restart on file changes):

```bash
npm run dev
```

The Express server serves the `frontend/` static files **and** the `/api` endpoints **and** the Socket.IO real-time service, all on a single port.

### How to access the application

Open **http://localhost:4000** in your browser.

**Demo accounts** (loaded by `npm run db:seed`):

| Role | Email | Password |
|---|---|---|
| Administrator | `admin@campus.edu` | `Admin123!` |
| Faculty | `faculty@campus.edu` | `Faculty123!` |
| Student | `student@campus.edu` | `Student123!` |

Or register a new student account from the **Sign Up** page.

> **Password reset:** no mailer is configured in development. Calling *Request Reset* returns a reset token in the API response and prints it to the server console so the workflow can be exercised locally.

---

## 📁 Project Structure

```
campus-connect/
├── frontend/
│   ├── index.html          # Landing page
│   ├── about.html          # About us
│   ├── login.html          # Login
│   ├── register.html       # Registration
│   ├── dashboard.html      # Student / Faculty dashboard
│   ├── admin.html          # Admin dashboard
│   ├── profile.html        # Profile
│   ├── announcements.html  # Announcements
│   ├── community.html      # Community discussions
│   ├── messages.html       # Real-time chat
│   ├── events.html         # Campus events
│   ├── resources.html      # Study materials
│   ├── notifications.html  # Notifications
│   ├── settings.html       # Settings / password
│   ├── css/style.css       # Design system
│   └── js/app.js           # Shared API client + shell
├── backend/
│   ├── config/             # db connection + session
│   ├── controllers/        # request handlers
│   ├── middleware/         # auth, validate, csrf, upload, rate limit, errors
│   ├── models/             # data access (one per table)
│   ├── routes/             # REST route definitions
│   ├── services/           # notifications + socket.io
│   ├── scripts/            # db init + seed
│   ├── uploads/            # uploaded files (git-ignored)
│   ├── app.js              # Express app
│   └── server.js           # HTTP + Socket.IO entry point
├── database/
│   ├── schema.sql          # Complete normalized schema
│   └── seed.sql            # Sample data
├── .env.example
├── .gitignore
├── package.json
└── README.md
```

---

## 📡 API Documentation

All API routes are prefixed with `/api`. Authentication uses a session cookie; state-changing requests (`POST`, `PUT`, `PATCH`, `DELETE`) must include the `X-CSRF-Token` header matching the `csrf_token` cookie (set automatically on any GET request).

### Auth
| Method | Endpoint | Description |
|---|---|---|
| `POST` | `/api/auth/register` | Register a student account |
| `POST` | `/api/auth/login` | Log in |
| `POST` | `/api/auth/logout` | Log out |
| `GET` | `/api/auth/me` | Current user |
| `POST` | `/api/auth/request-reset` | Request password reset token |
| `POST` | `/api/auth/reset-password` | Reset password with token |
| `POST` | `/api/auth/change-password` | Change password while logged in |

### Profile & Departments
| Method | Endpoint | Description |
|---|---|---|
| `GET` | `/api/profile` | Current user + profile |
| `PUT` | `/api/profile` | Update profile |
| `GET` | `/api/profile/departments` | List departments |

### Announcements
| Method | Endpoint | Auth | Description |
|---|---|---|---|
| `GET` | `/api/announcements` | any | List (`?search=`, `?category=`, `?pinned=true`) |
| `GET` | `/api/announcements/:id` | any | Get one |
| `POST` | `/api/announcements` | faculty, admin | Create |
| `PUT` | `/api/announcements/:id` | author, admin | Edit |
| `DELETE` | `/api/announcements/:id` | author, admin | Delete |

### Community (Posts)
| Method | Endpoint | Description |
|---|---|---|
| `GET` | `/api/posts` | List (`?search=`) |
| `GET` | `/api/posts/:id` | Post + comments |
| `POST` | `/api/posts` | Create post |
| `PUT` | `/api/posts/:id` | Edit own post |
| `DELETE` | `/api/posts/:id` | Delete own/admin |
| `POST` | `/api/posts/:id/like` | Like |
| `DELETE` | `/api/posts/:id/like` | Unlike |
| `POST` | `/api/posts/:id/comments` | Comment |
| `DELETE` | `/api/posts/:id/comments/:commentId` | Delete comment |
| `POST` | `/api/posts/:id/report` | Report post |

### Messages
| Method | Endpoint | Description |
|---|---|---|
| `GET` | `/api/messages/users` | Users available to chat |
| `GET` | `/api/messages/conversations` | Conversation list |
| `POST` | `/api/messages/conversations` | Start conversation |
| `GET` | `/api/messages/conversations/:id` | History (participants only) |
| `POST` | `/api/messages/conversations/:id/messages` | Send message |

Real-time events (Socket.IO): `chat:send` (client→server, with ack), `chat:message`, `typing`, `presence:update`.

### Events
| Method | Endpoint | Auth | Description |
|---|---|---|---|
| `GET` | `/api/events` | any | List (`?search=`, `?category=`, `?upcoming=true`) |
| `GET` | `/api/events/:id` | any | Get one |
| `POST` | `/api/events` | faculty, admin | Create |
| `PUT` | `/api/events/:id` | organizer, admin | Edit |
| `DELETE` | `/api/events/:id` | organizer, admin | Delete |
| `POST` | `/api/events/:id/register` | any | Register |
| `DELETE` | `/api/events/:id/register` | any | Unregister |
| `GET` | `/api/events/:id/participants` | any | Participant list |

### Study Materials
| Method | Endpoint | Description |
|---|---|---|
| `GET` | `/api/materials` | List (`?search=`, `?department=`, `?subject=`) |
| `POST` | `/api/materials` | Upload (multipart: `file` + fields) |
| `GET` | `/api/materials/:id/download` | Download |
| `DELETE` | `/api/materials/:id` | Delete (uploader/admin) |

### Notifications & Reports
| Method | Endpoint | Auth | Description |
|---|---|---|---|
| `GET` | `/api/notifications` | any | List (`?unread=true`) |
| `GET` | `/api/notifications/unread-count` | any | Unread count |
| `POST` | `/api/notifications/:id/read` | any | Mark read |
| `POST` | `/api/notifications/read-all` | any | Mark all read |
| `POST` | `/api/reports` | any | Report content |
| `GET` | `/api/reports` | admin | List reports |
| `PATCH` | `/api/reports/:id` | admin | Resolve/dismiss |

### Admin
| Method | Endpoint | Description |
|---|---|---|
| `GET` | `/api/admin/stats` | Dashboard statistics + activity |
| `GET` | `/api/admin/users` | List users |
| `POST` | `/api/admin/users` | Create user |
| `PATCH` | `/api/admin/users/:id/status` | Set user status |
| `GET` | `/api/admin/departments` | List departments |
| `POST` | `/api/admin/departments` | Create department |
| `PUT` | `/api/admin/departments/:id` | Update department |
| `DELETE` | `/api/admin/departments/:id` | Delete department |

---

## 🧪 Testing

Tests are written with Node's built-in test runner and `supertest`, and exercise registration, login/logout, role-based access, database connectivity, CRUD operations, messaging, event registration, file uploads, API validation, CSRF, and unauthorized access.

Each test worker appends its process ID to an isolated **test database prefix** (`TEST_DB_NAME`, default `campus_connect_test`); the helper creates the schema and seeds it automatically.

```bash
# Ensure MySQL is running and your backend/.env credentials are valid.
REQUIRE_MYSQL=1 npm test
```

If MySQL is not reachable, the tests detect it and **skip gracefully** (rather than failing), so the suite is safe to run in any environment. To run against a real database, make sure MySQL is up and `backend/.env` points to it.

---

## 🔒 Security Notes

- Passwords are never stored in plain text — hashed with bcrypt (cost factor 10).
- All SQL uses parameterized queries to prevent injection.
- Sessions are HTTP-only, signed cookies; CSRF is enforced on all state-changing requests.
- Role-based middleware guards every privileged endpoint.
- File uploads are validated by type (whitelist) and size.
- Errors are centralized and never leak stack traces or secrets in production.

> **Production note:** the default in-memory session store is fine for development. For a multi-process production deployment, swap in a durable session store (e.g. `connect-redis`) and set `NODE_ENV=production`.

---

## 📄 License

Provided as-is for educational and demonstration purposes.
