-- Jobzee schema and seeds
CREATE TABLE IF NOT EXISTS users ( id SERIAL PRIMARY KEY, username VARCHAR(100) UNIQUE NOT NULL, password_hash TEXT NOT NULL, full_name VARCHAR(200), role VARCHAR(20) DEFAULT 'student', company VARCHAR(200), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP );
CREATE TABLE IF NOT EXISTS jobs ( id SERIAL PRIMARY KEY, title VARCHAR(200) NOT NULL, description TEXT, location VARCHAR(200), salary VARCHAR(100), poster_id INT REFERENCES users(id) ON DELETE CASCADE, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP );
CREATE TABLE IF NOT EXISTS applications ( id SERIAL PRIMARY KEY, job_id INT REFERENCES jobs(id) ON DELETE CASCADE, applicant_id INT REFERENCES users(id) ON DELETE CASCADE, resume_path TEXT, cover_letter TEXT, status VARCHAR(20) DEFAULT 'pending', created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP );
-- Seed users (bcrypt hashes)
INSERT INTO users(username,password_hash,full_name,role) VALUES ('Thirumal.D','$2b$12$8VEJhS287UPQVv.OgT4l9etZaC3fUpT6njHoJvz2bYcBGysM73hke','Thirumal D','student') ON CONFLICT(username) DO NOTHING;
INSERT INTO users(username,password_hash,full_name,role) VALUES ('recruiter1','$2b$12$1bKXiBwyHNdEjXc2ZGTkruwwiWnmSEpIAKleEUNQyedQcqiROgDvC','Recruiter One','recruiter') ON CONFLICT(username) DO NOTHING;
INSERT INTO users(username,password_hash,full_name,role) VALUES ('admin','$2b$12$kHRqbNjYGvqZxOdf8NttHeZa0VR4CI89VcPWaLE714wpBUk2IWIlq','Admin User','admin') ON CONFLICT(username) DO NOTHING;
