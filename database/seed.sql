-- ============================================================================
-- CAMPUS CONNECT - Seed Data
-- Run AFTER schema.sql. Passwords are bcrypt-hashed (never plain text).
--   admin@campus.edu     / Admin123!
--   faculty@campus.edu   / Faculty123!
--   student@campus.edu   / Student123!
-- ============================================================================

USE campus_connect;

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE reports;
TRUNCATE TABLE notifications;
TRUNCATE TABLE study_materials;
TRUNCATE TABLE event_registrations;
TRUNCATE TABLE events;
TRUNCATE TABLE messages;
TRUNCATE TABLE conversations;
TRUNCATE TABLE post_likes;
TRUNCATE TABLE comments;
TRUNCATE TABLE posts;
TRUNCATE TABLE announcements;
TRUNCATE TABLE faculty_profiles;
TRUNCATE TABLE student_profiles;
TRUNCATE TABLE users;
TRUNCATE TABLE departments;
SET FOREIGN_KEY_CHECKS = 1;

-- Departments
INSERT INTO departments (name, code, description) VALUES
  ('Computer Science', 'CS', 'Computer science and software engineering.'),
  ('Electrical Engineering', 'EE', 'Electrical and electronics engineering.'),
  ('Mathematics', 'MATH', 'Applied and pure mathematics.'),
  ('Business Administration', 'BBA', 'Business and management studies.'),
  ('English Literature', 'ENG', 'Language, literature and humanities.');

-- Users (bcrypt hashes generated with cost factor 10)
INSERT INTO users (email, full_name, password_hash, role, status, is_verified) VALUES
  ('admin@campus.edu',   'System Administrator', '$2a$10$VpO6Carw/xql.nWDDzS7Nu7ZWE8I5/OFznJn5zi6T46vkrIrjrntW', 'admin',   'active',   1),
  ('faculty@campus.edu', 'Dr. Ayesha Rahman',   '$2a$10$vJ1fHGKN9/.ug1OKTi/gju882jOvPMec3dLrBjfyMl5Ab1wWKkYum', 'faculty', 'active',   1),
  ('student@campus.edu', 'Bilal Ahmad',         '$2a$10$/c7snGOQOROiypO1c2I/AuTw3cpCtbCjDsMIPda8gloDVVVV.YAta', 'student', 'active',   1);

-- Student profile
INSERT INTO student_profiles (user_id, student_id, department_id, major, enrollment_year, phone, bio) VALUES
  (3, 'S-2021-0042', 1, 'Software Engineering', 2021, '+92-300-1234567', 'Second-year student interested in web development and distributed systems.');

-- Faculty profile
INSERT INTO faculty_profiles (user_id, faculty_id, department_id, designation, phone, bio) VALUES
  (2, 'F-2015-0118', 1, 'Associate Professor', '+92-300-9876543', 'Researches software engineering, compilers and program analysis.');

-- Announcements (authored by faculty/admin)
INSERT INTO announcements (user_id, category, title, content, is_pinned) VALUES
  (2, 'Academic', 'Semester II Course Registration Open',
   'Course registration for Semester II is now open. Please log in and complete your registration before the deadline.', 1),
  (2, 'Examination', 'Mid-Term Exam Schedule Announced',
   'The mid-term examination schedule has been published. Check the events page for venue and timing details.', 0),
  (2, 'Events', 'Annual Tech Festival - Hackathon',
   'Join the campus tech festival hackathon. Registrations are open to all students. See the events page to register.', 0),
  (1, 'Administration', 'University Library Extended Hours',
   'The central library will remain open until 11:00 PM during the examination period.', 0);

-- Community posts
INSERT INTO posts (user_id, title, content) VALUES
  (3, 'Best resources for learning React?',
   'I am looking for recommended resources to learn React. Any suggestions from seniors would be greatly appreciated.'),
  (3, 'Study group for Data Structures',
   'Looking for a small study group for Data Structures. We can meet in the library twice a week.');

-- Comments
INSERT INTO comments (post_id, user_id, content) VALUES
  (1, 2, 'I recommend the official React documentation plus a project-based course.'),
  (1, 2, 'MDN Web Docs are excellent for fundamentals.');

-- Likes
INSERT INTO post_likes (post_id, user_id) VALUES
  (1, 2), (1, 3), (2, 2);

-- Events
INSERT INTO events (user_id, category, title, description, location, event_date, capacity) VALUES
  (2, 'Workshop', 'Intro to Cloud Computing Workshop',
   'A hands-on workshop covering the fundamentals of cloud computing and deployment.',
   'Main Campus - Lab 3', DATE_ADD(NOW(), INTERVAL 7 DAY), 40),
  (2, 'Seminar', 'AI Research Seminar',
   'A seminar on recent advances in artificial intelligence and machine learning.',
   'Main Campus - Auditorium 1', DATE_ADD(NOW(), INTERVAL 14 DAY), 120),
  (1, 'Festival', 'Campus Tech Festival',
   'Annual technology festival featuring competitions, exhibitions and guest talks.',
   'Main Campus - Ground', DATE_ADD(NOW(), INTERVAL 21 DAY), 500);

-- Event registrations
INSERT INTO event_registrations (event_id, user_id) VALUES
  (1, 3);

-- Study materials
INSERT INTO study_materials (user_id, department_id, subject, title, description,
                              file_path, original_name, mime_type, file_size) VALUES
  (2, 1, 'Web Development', 'React Fundamentals Lecture Notes',
   'Lecture notes covering React components, state and props.',
   'uploads/seed/react-fundamentals.pdf', 'react-fundamentals.pdf', 'application/pdf', 204800),
  (2, 1, 'Data Structures', 'Data Structures - Sample Problems',
   'A collection of solved problems for common data structures.',
   'uploads/seed/data-structures-problems.pdf', 'data-structures-problems.pdf', 'application/pdf', 307200);

-- Notifications
INSERT INTO notifications (user_id, type, message, link, is_read) VALUES
  (3, 'announcement', 'New announcement: Semester II Course Registration Open', '/announcements.html', 0),
  (3, 'event', 'Upcoming event: Intro to Cloud Computing Workshop', '/events.html', 0),
  (3, 'message', 'New message from Dr. Ayesha Rahman', '/messages.html', 0);

SET FOREIGN_KEY_CHECKS = 1;
