-- Mock data for alumni management platform

-- Insert into users table (for login)
INSERT INTO users (username, password, user_type) VALUES
('john_doe', 'password123', 'alumni'),
('jane_smith', 'password123', 'alumni'),
('bob_johnson', 'password123', 'alumni'),
('alice_brown', 'password123', 'student'),
('charlie_wilson', 'password123', 'student');

-- Insert into alumni table
INSERT INTO alumni (alumni_name, alumni_email, alumni_mobile, alumni_department, alumni_graduated_year, alumni_username, alumni_password) VALUES
('John Doe', 'john.doe@email.com', '1234567890', 'CSE', 2020, 'john_doe', 'password123'),
('Jane Smith', 'jane.smith@email.com', '1234567891', 'ENTC', 2019, 'jane_smith', 'password123'),
('Bob Johnson', 'bob.johnson@email.com', '1234567892', 'MECH', 2018, 'bob_johnson', 'password123');

-- Insert into students table
INSERT INTO students (student_name, student_email, student_mobile, student_department, student_graduation_year, student_username, student_password) VALUES
('Alice Brown', 'alice.brown@email.com', '1234567893', 'CSE', 2025, 'alice_brown', 'password123'),
('Charlie Wilson', 'charlie.wilson@email.com', '1234567894', 'AIDS', 2024, 'charlie_wilson', 'password123');

-- Insert into alumni_stories table
INSERT INTO alumni_stories (alumni_username, alumni_name, alumni_story) VALUES
('john_doe', 'John Doe', 'After graduating, I started my career at TechCorp and now lead a team of 10 developers. The key to success is continuous learning and networking.'),
('jane_smith', 'Jane Smith', 'My journey in engineering taught me that perseverance is key. I now work as a senior engineer at InnovateLabs.'),
('bob_johnson', 'Bob Johnson', 'From mechanical engineering to entrepreneurship, my alumni network helped me launch my startup. Stay connected!');

-- Insert into mentorship_programs table
INSERT INTO mentorship_programs (mentor_name, program_name, program_type, program_location) VALUES
('John Doe', 'Tech Leadership Program', 'Career Development', 'Online'),
('Jane Smith', 'Engineering Excellence', 'Technical Skills', 'Mumbai'),
('Bob Johnson', 'Startup Mentorship', 'Entrepreneurship', 'Virtual');

-- Insert into events table
INSERT INTO events (event_title, event_description, event_date, event_location, event_organizer) VALUES
('Alumni Reunion 2024', 'Annual alumni reunion to reconnect and network', '2024-12-15', 'College Auditorium', 'john_doe'),
('Tech Talk Series', 'Monthly tech talks by industry experts', '2024-11-20', 'Online', 'jane_smith'),
('Career Fair 2024', 'Connect with top companies for job opportunities', '2024-11-25', 'College Campus', 'bob_johnson');

-- Insert into jobs table
INSERT INTO jobs (job_title, job_company, job_description, job_location, job_posted_by, job_posted_date, job_apply_link) VALUES
('Software Engineer', 'TechCorp', 'Develop and maintain web applications using Java and Spring Boot', 'Mumbai', 'john_doe', '2024-11-01', 'https://techcorp.com/careers/software-engineer'),
('Data Scientist', 'DataTech', 'Analyze large datasets and build ML models', 'Bangalore', 'jane_smith', '2024-11-02', 'https://datatech.com/jobs/data-scientist'),
('Mechanical Engineer', 'AutoCorp', 'Design and test automotive components', 'Pune', 'bob_johnson', '2024-11-03', 'https://autocorp.com/careers/mechanical-engineer');

-- Insert into mentorship_requests table
INSERT INTO mentorship_requests (student_username, alumni_username, message, status, requested_date) VALUES
('alice_brown', 'john_doe', 'I am interested in software development career guidance', 'pending', '2024-11-05'),
('charlie_wilson', 'jane_smith', 'Looking for advice on data science projects', 'accepted', '2024-11-06');