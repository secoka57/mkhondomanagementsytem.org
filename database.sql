-- MKHONDO ISMS - Complete Database Schema
-- Run this in PostgreSQL to create all tables

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Users Table
CREATE TABLE IF NOT EXISTS users (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(50) DEFAULT 'parent',
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    id_number VARCHAR(20),
    id_type VARCHAR(20) DEFAULT 'sa_id',
    is_active BOOLEAN DEFAULT true,
    last_login TIMESTAMP,
    created_by UUID,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Schools Table
CREATE TABLE IF NOT EXISTS schools (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(255) NOT NULL,
    emis_number VARCHAR(50) UNIQUE NOT NULL,
    address VARCHAR(500),
    phone VARCHAR(20),
    email VARCHAR(255),
    principal_name VARCHAR(100),
    school_type VARCHAR(50) NOT NULL,
    capacity INTEGER DEFAULT 500,
    current_enrolment INTEGER DEFAULT 0,
    catchment_area VARCHAR(255),
    zone VARCHAR(50),
    municipality VARCHAR(100) DEFAULT 'Mkhondo',
    circuit VARCHAR(100),
    district VARCHAR(100),
    is_active BOOLEAN DEFAULT true,
    latitude DECIMAL(10,8),
    longitude DECIMAL(11,8),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Learners Table
CREATE TABLE IF NOT EXISTS learners (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    parent_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    gender VARCHAR(20) NOT NULL,
    date_of_birth DATE NOT NULL,
    birth_certificate_number VARCHAR(50),
    grade_applying_for VARCHAR(20) NOT NULL,
    current_grade VARCHAR(20),
    previous_school VARCHAR(255),
    previous_school_address VARCHAR(500),
    transfer_letter VARCHAR(500),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    emergency_contact_relationship VARCHAR(50),
    medical_conditions TEXT,
    allergies TEXT,
    special_needs TEXT,
    status VARCHAR(50) DEFAULT 'registered',
    enrollment_date DATE,
    academic_year INTEGER,
    photo_url VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Applications Table
CREATE TABLE IF NOT EXISTS applications (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    learner_id UUID NOT NULL REFERENCES learners(id) ON DELETE CASCADE,
    school_id UUID NOT NULL REFERENCES schools(id) ON DELETE CASCADE,
    parent_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    status VARCHAR(50) DEFAULT 'pending',
    application_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    documents_verified BOOLEAN DEFAULT false,
    principal_approval BOOLEAN,
    principal_notes TEXT,
    rejection_reason TEXT,
    placement_date TIMESTAMP,
    accepted_by_parent BOOLEAN DEFAULT false,
    academic_year INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Documents Table
CREATE TABLE IF NOT EXISTS documents (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    application_id UUID NOT NULL REFERENCES applications(id) ON DELETE CASCADE,
    document_type VARCHAR(100) NOT NULL,
    file_path VARCHAR(500) NOT NULL,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    verified BOOLEAN DEFAULT false,
    verified_by UUID REFERENCES users(id),
    verified_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Attendance Table
CREATE TABLE IF NOT EXISTS attendance (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    learner_id UUID NOT NULL REFERENCES learners(id) ON DELETE CASCADE,
    date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    marked_by UUID REFERENCES users(id),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(learner_id, date)
);

-- Classes Table
CREATE TABLE IF NOT EXISTS classes (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    school_id UUID NOT NULL REFERENCES schools(id) ON DELETE CASCADE,
    grade VARCHAR(20) NOT NULL,
    class_name VARCHAR(50) NOT NULL,
    teacher_id UUID REFERENCES users(id),
    capacity INTEGER DEFAULT 30,
    academic_year INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Assessments Table
CREATE TABLE IF NOT EXISTS assessments (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    learner_id UUID NOT NULL REFERENCES learners(id) ON DELETE CASCADE,
    subject_id VARCHAR(100) NOT NULL,
    term INTEGER NOT NULL,
    year INTEGER NOT NULL,
    marks INTEGER CHECK (marks >= 0 AND marks <= 100),
    comments TEXT,
    captured_by UUID REFERENCES users(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes for better performance
CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);
CREATE INDEX IF NOT EXISTS idx_users_role ON users(role);
CREATE INDEX IF NOT EXISTS idx_learners_parent ON learners(parent_id);
CREATE INDEX IF NOT EXISTS idx_applications_school ON applications(school_id);
CREATE INDEX IF NOT EXISTS idx_applications_parent ON applications(parent_id);
CREATE INDEX IF NOT EXISTS idx_applications_status ON applications(status);
CREATE INDEX IF NOT EXISTS idx_attendance_learner ON attendance(learner_id);
CREATE INDEX IF NOT EXISTS idx_attendance_date ON attendance(date);

-- Insert sample schools
INSERT INTO schools (name, emis_number, address, phone, email, principal_name, school_type, capacity, zone) 
VALUES 
('Mkhondo Primary School', 'MP001', '123 Main Street, Mkhondo', '017 801 1000', 'principal@mkhondoprim.co.za', 'Mr. John Smith', 'Primary', 500, 'Zone A'),
('Mkhondo Secondary School', 'MS001', '456 High Street, Mkhondo', '017 801 2000', 'principal@mkhondosec.co.za', 'Mrs. Jane Doe', 'Secondary', 800, 'Zone B'),
('Sibongile Pre-School', 'SP001', '789 Early Ave, Mkhondo', '017 801 3000', 'admin@sibongileecd.co.za', 'Ms. Sarah Johnson', 'ECD', 100, 'Zone A'),
('Lethukuthula Primary', 'LP001', '321 School Road, Mkhondo', '017 801 4000', 'info@lethukuthula.co.za', 'Mr. David Brown', 'Primary', 600, 'Zone B'),
('Thandokuhle High School', 'TH001', '654 Education Ave, Mkhondo', '017 801 5000', 'admin@thandokuhle.co.za', 'Mrs. Emily White', 'Secondary', 900, 'Zone C')
ON CONFLICT (emis_number) DO NOTHING;

-- Insert admin user (password: admin123 - hashed with bcrypt)
-- You can generate a new hash using bcrypt online tool or Node.js
INSERT INTO users (email, password, role, first_name, last_name, phone, is_active) 
VALUES 
('admin@mkhondo.gov.za', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin', 'System', 'Administrator', '017 801 0000', true)
ON CONFLICT (email) DO NOTHING;

-- Insert test parent (password: parent123)
INSERT INTO users (email, password, role, first_name, last_name, phone, is_active) 
VALUES 
('parent@test.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'parent', 'Test', 'Parent', '082 123 4567', true)
ON CONFLICT (email) DO NOTHING;

-- Insert test school admin (password: school123)
INSERT INTO users (email, password, role, first_name, last_name, phone, is_active) 
VALUES 
('school@test.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'school_admin', 'School', 'Admin', '082 987 6543', true)
ON CONFLICT (email) DO NOTHING;

-- Insert test municipality official (password: official123)
INSERT INTO users (email, password, role, first_name, last_name, phone, is_active) 
VALUES 
('official@test.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'municipality', 'Municipality', 'Official', '082 456 7890', true)
ON CONFLICT (email) DO NOTHING;

-- Insert sample learners
INSERT INTO learners (parent_id, first_name, last_name, gender, date_of_birth, grade_applying_for, status, academic_year)
SELECT 
    id as parent_id,
    'John' as first_name,
    'Doe' as last_name,
    'Male' as gender,
    '2015-03-15'::DATE as date_of_birth,
    'Grade 1' as grade_applying_for,
    'registered' as status,
    2024 as academic_year
FROM users WHERE email = 'parent@test.com'
ON CONFLICT DO NOTHING;

INSERT INTO learners (parent_id, first_name, last_name, gender, date_of_birth, grade_applying_for, status, academic_year)
SELECT 
    id as parent_id,
    'Jane' as first_name,
    'Doe' as last_name,
    'Female' as gender,
    '2016-07-20'::DATE as date_of_birth,
    'Grade R' as grade_applying_for,
    'registered' as status,
    2024 as academic_year
FROM users WHERE email = 'parent@test.com'
ON CONFLICT DO NOTHING;

-- Insert sample applications
INSERT INTO applications (learner_id, school_id, parent_id, status, academic_year)
SELECT 
    l.id as learner_id,
    s.id as school_id,
    u.id as parent_id,
    'pending' as status,
    2024 as academic_year
FROM learners l
CROSS JOIN (SELECT id FROM schools LIMIT 1) s
JOIN users u ON u.email = 'parent@test.com'
WHERE l.first_name = 'John'
ON CONFLICT DO NOTHING;

-- Verify data inserted
SELECT 'Users count: ' || COUNT(*) FROM users;
SELECT 'Schools count: ' || COUNT(*) FROM schools;
SELECT 'Learners count: ' || COUNT(*) FROM learners;
SELECT 'Applications count: ' || COUNT(*) FROM applications;
