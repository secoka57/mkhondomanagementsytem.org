# MKHONDO INTEGRATED SCHOOL MANAGEMENT SYSTEM (ISMS)
## Technical Specification Document

---

## 1. PROJECT OVERVIEW

**Project Name:** Mkhondo Integrated School Management System (ISMS)  
**Project Type:** Enterprise Full-Stack Web Application  
**Core Functionality:** Centralized digital platform for managing ALL schools within Mkhondo Local Municipality - from Pre-School (ECD) to Grade 12, with fully online learner registration and admissions as the core function.  
**Target Users:** Parents, Learners, Educators, School Administrators, Principals, SGBs, Municipality Officials, Circuit/District Officials, DBE Officials, System Administrators

---

## 2. TECHNOLOGY STACK

### Backend
- **Runtime:** Node.js v18+
- **Framework:** Express.js v4.18+
- **Database:** PostgreSQL v15
- **ORM:** Sequelize v6
- **Authentication:** JWT (JSON Web Tokens)
- **Password Hashing:** bcryptjs
- **File Upload:** Multer
- **Email:** Nodemailer
- **SMS:** Twilio (placeholder)

### Frontend
- **Framework:** React 18
- **Styling:** Tailwind CSS 3
- **State Management:** React Context API
- **HTTP Client:** Axios
- **Routing:** React Router v6
- **Icons:** Lucide React
- **Charts:** Recharts
- **Forms:** React Hook Form
- **Validation:** Yup

### DevOps
- **Containerization:** Docker & Docker Compose
- **Port:** 3000 (Frontend), 5000 (Backend)

---

## 3. DATABASE SCHEMA

### Users Table
- id, email, password, role, first_name, last_name, phone, id_number, created_at, updated_at

### Parents Table
- id, user_id, id_number, id_type, address, occupation, employer

### Learners Table
- id, parent_id, first_name, last_name, gender, date_of_birth, birth_certificate_number, gradeApplyingFor, previous_school, transfer_letter, emergency_contact, medical_info, status

### Schools Table
- id, name, emis_number, address, phone, email, principal_name, school_type (ECD/Primary/Secondary), capacity, catchment_area, zone

### Applications Table
- id, learner_id, school_id, parent_id, status, application_date, documents_verified, principal_approval, placement_date, academic_year

### Documents Table
- id, application_id, document_type, file_path, uploaded_at, verified

### Attendance Table
- id, learner_id, date, status, marked_by

### Assessments Table
- id, learner_id, subject_id, term, year, marks, comments, captured_by

### Classes Table
- id, school_id, grade, class_name, teacher_id, capacity

---

## 4. USER ROLES & ACCESS CONTROL

| Role | Permissions |
|------|-------------|
| parent | Register learners, submit applications, upload documents, track status, accept placement |
| learner | View timetable, results, attendance |
| educator | View class lists, capture attendance, capture assessments |
| school_admin | Verify applications, manage learner records, allocate classes |
| principal | Approve/reject admissions, monitor enrollment, view dashboards |
| sgb | Governance oversight, view statistics |
| municipality | Monitor all schools, view reports |
| circuit | Monitor circuit schools |
| district | Monitor district schools |
| dbe | National oversight |
| admin | Full system access |

---

## 5. API ENDPOINTS

### Authentication
- POST /api/auth/register
- POST /api/auth/login
- GET /api/auth/me

### Learners
- POST /api/learners
- GET /api/learners
- GET /api/learners/:id
- PUT /api/learners/:id

### Applications
- POST /api/applications
- GET /api/applications
- GET /api/applications/:id
- PUT /api/applications/:id/approve
- PUT /api/applications/:id/reject
- PUT /api/applications/:id/accept

### Schools
- GET /api/schools
- GET /api/schools/:id
- POST /api/schools
- PUT /api/schools/:id

### Reports
- GET /api/reports/enrolment
- GET /api/reports/applications
- GET /api/reports/capacity

---

## 6. WEBSITE STRUCTURE

### Public Website
- Homepage
- About ISMS
- Schools Directory
- Admissions Guide
- Contact & Support
- Login/Register

### Parent Portal
- Dashboard
- Learner Registration
- Online Admissions
- Document Uploads
- Application Tracking
- Notifications

### School Portal
- Applications Management
- Learner Records
- Class Allocation
- Attendance
- Academic Management
- Reports

### Officials Portal
- Municipality Dashboard
- Circuit & District Views
- Enrolment Statistics
- Capacity Monitoring
- Compliance Reports

---

## 7. ADMISSIONS WORKFLOW

1. Parent creates account
2. Parent registers learner(s)
3. Parent selects grade and school
4. Parent uploads documents (birth cert, ID, proof of residence, etc.)
5. System validates documents
6. School admin verifies application
7. Principal approves or rejects
8. Parent receives SMS/Email notification
9. Parent accepts/declines placement
10. Learner automatically enrolled

---

## 8. SECURITY REQUIREMENTS

- JWT authentication with refresh tokens
- Passwords hashed with bcrypt
- Role-based access control
- Input validation and sanitization
- SQL injection prevention
- XSS prevention
- CORS configuration
- Rate limiting
- Audit logging
- POPIA-compliant data storage

---

## 9. DEPLOYMENT

- Docker Compose for local development
- PostgreSQL database container
- Backend API container
- Frontend React app container
- Nginx reverse proxy (optional)

---

## 10. ACCEPTANCE CRITERIA

1. ✅ Users can register and login with role-based access
2. ✅ Parents can register learners and submit online applications
3. ✅ Documents can be uploaded and verified
4. ✅ School admins can verify and principals can approve applications
5. ✅ Parents receive notifications and can accept placements
6. ✅ Real-time dashboards display enrolment statistics
7. ✅ All API endpoints are functional
8. ✅ System is containerized with Docker
9. ✅ POPIA compliance measures implemented
10. ✅ Responsive design works on mobile and desktop

---

*Document Version: 1.0*  
*Created: For Mkhondo Local Municipality, South Africa*
