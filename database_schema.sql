-- Database schema for alumni management platform

-- Create database
CREATE DATABASE IF NOT EXISTS alumni;
USE alumni;

-- Users table for login
CREATE TABLE IF NOT EXISTS users (
    username VARCHAR(50) PRIMARY KEY,
    password VARCHAR(100) NOT NULL,
    user_type ENUM('alumni', 'student') NOT NULL
);

-- Alumni table
CREATE TABLE IF NOT EXISTS alumni (
    alumni_username VARCHAR(50) PRIMARY KEY,
    alumni_name VARCHAR(100) NOT NULL,
    alumni_email VARCHAR(100) NOT NULL UNIQUE,
    alumni_mobile VARCHAR(15),
    alumni_department VARCHAR(50),
    alumni_graduated_year INT,
    alumni_password VARCHAR(100) NOT NULL,
    FOREIGN KEY (alumni_username) REFERENCES users(username) ON DELETE CASCADE
);

-- Students table
CREATE TABLE IF NOT EXISTS students (
    student_username VARCHAR(50) PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    student_email VARCHAR(100) NOT NULL UNIQUE,
    student_mobile VARCHAR(15),
    student_department VARCHAR(50),
    student_graduation_year INT,
    student_password VARCHAR(100) NOT NULL,
    FOREIGN KEY (student_username) REFERENCES users(username) ON DELETE CASCADE
);

-- Alumni stories table
CREATE TABLE IF NOT EXISTS alumni_stories (
    story_id INT AUTO_INCREMENT PRIMARY KEY,
    alumni_username VARCHAR(50) NOT NULL,
    alumni_name VARCHAR(100) NOT NULL,
    alumni_story TEXT NOT NULL,
    FOREIGN KEY (alumni_username) REFERENCES alumni(alumni_username) ON DELETE CASCADE
);

-- Mentorship programs table
CREATE TABLE IF NOT EXISTS mentorship_programs (
    program_id INT AUTO_INCREMENT PRIMARY KEY,
    mentor_name VARCHAR(100) NOT NULL,
    program_name VARCHAR(200) NOT NULL,
    program_type VARCHAR(100),
    program_location VARCHAR(100)
);

-- Events table
CREATE TABLE IF NOT EXISTS events (
    event_id INT AUTO_INCREMENT PRIMARY KEY,
    event_title VARCHAR(200) NOT NULL,
    event_description TEXT,
    event_date DATE NOT NULL,
    event_location VARCHAR(200),
    event_organizer VARCHAR(50) NOT NULL,
    FOREIGN KEY (event_organizer) REFERENCES alumni(alumni_username) ON DELETE CASCADE
);

-- Jobs table
CREATE TABLE IF NOT EXISTS jobs (
    job_id INT AUTO_INCREMENT PRIMARY KEY,
    job_title VARCHAR(200) NOT NULL,
    job_company VARCHAR(100) NOT NULL,
    job_description TEXT,
    job_location VARCHAR(200),
    job_posted_by VARCHAR(50) NOT NULL,
    job_posted_date DATE NOT NULL,
    job_apply_link VARCHAR(500),
    FOREIGN KEY (job_posted_by) REFERENCES alumni(alumni_username) ON DELETE CASCADE
);

-- Mentorship requests table
CREATE TABLE IF NOT EXISTS mentorship_requests (
    request_id INT AUTO_INCREMENT PRIMARY KEY,
    student_username VARCHAR(50) NOT NULL,
    alumni_username VARCHAR(50) NOT NULL,
    message TEXT,
    status ENUM('pending', 'accepted', 'rejected') DEFAULT 'pending',
    requested_date DATE NOT NULL,
    FOREIGN KEY (student_username) REFERENCES students(student_username) ON DELETE CASCADE,
    FOREIGN KEY (alumni_username) REFERENCES alumni(alumni_username) ON DELETE CASCADE
);