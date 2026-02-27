# MKHONDO INTEGRATED SCHOOL MANAGEMENT SYSTEM (ISMS)

## Overview

A comprehensive, production-ready web-based Integrated School Management System for Mkhondo Local Municipality, South Africa. The system manages ALL schools from Pre-School (ECD) to Grade 12 with fully online learner registration and admissions as the core function.

## Features

### Core Functionality
- ✅ 100% Online Learner Registration
- ✅ Online Admissions and Placements
- ✅ Document Upload and Verification
- ✅ Real-time Dashboards and Reports
- ✅ Role-Based Access Control (RBAC)
- ✅ POPIA Compliant Data Storage
- ✅ Multi-Portal System (Parent, School, Officials)

### User Portals
- **Public Website**: Homepage, Schools Directory, Admissions Guide, Contact
- **Parent Portal**: Dashboard, Learner Registration, Applications, Document Uploads
- **School Portal**: Applications Management, Learner Records, Attendance, Assessments
- **Officials Portal**: Municipality Dashboard, Enrolment Reports, Capacity Reports

### User Roles
- Parent/Guardian
- Learner (Limited Access)
- Educator
- School Administrator
- Principal
- School Governing Body (SGB)
- Municipality/Circuit/District/DBE Officials
- System Administrator

## Technology Stack

### Backend
- **Runtime**: Node.js v18+
- **Framework**: Express.js v4.18+
- **Database**: PostgreSQL v15
- **ORM**: Sequelize v6
- **Authentication**: JWT (JSON Web Tokens)
- **Security**: bcryptjs, helmet, cors, express-rate-limit

### Frontend
- **Framework**: React 18
- **Styling**: Tailwind CSS 3
- **State Management**: React Context API
- **HTTP Client**: Axios
- **Routing**: React Router v6
- **Charts**: Recharts

### DevOps
- **Containerization**: Docker & Docker Compose
- **Ports**: 3000 (Frontend), 5000 (Backend), 5432 (PostgreSQL)

## Quick Start

### Prerequisites
- Docker Desktop installed
- Git (optional)

### Installation

1. **Clone or extract the project**
   ```bash
   cd mkhondo-isms
   ```

2. **Start with Docker Compose**
   ```bash
   docker-compose up -d
   ```

3. **Access the application**
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:5000
   - Database: localhost:5432

### Manual Setup (Without Docker)

#### Backend Setup
```bash
cd backend
npm install

# Create PostgreSQL database
createdb mkhondo_isms

# Configure environment variables
cp .env.example .env
# Edit .env with your database credentials

# Start server
npm run dev
```

#### Frontend Setup
```bash
cd frontend
npm install
npm start
```

## API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - User login
- `GET /api/auth/me` - Get current user

### Learners
- `POST /api/learners` - Register learner
- `GET /api/learners` - Get all learners
- `GET /api/learners/:id` - Get learner by ID
- `PUT /api/learners/:id` - Update learner

### Applications
- `POST /api/applications` - Submit application
- `GET /api/applications` - Get all applications
- `GET /api/applications/my` - Get my applications
- `PUT /api/applications/:id/approve` - Approve application
- `PUT /api/applications/:id/reject` - Reject application
- `PUT /api/applications/:id/accept` - Accept placement

### Schools
- `GET /api/schools` - Get all schools
- `GET /api/schools/:id` - Get school by ID
- `POST /api/schools` - Create school (Admin only)

### Reports
- `GET /api/reports/dashboard` - Dashboard statistics
- `GET /api/reports/enrolment` - Enrolment reports
- `GET /api/reports/capacity` - Capacity reports

## Database Schema

### Core Tables
- **users**: User accounts and authentication
- **schools**: School information and capacity
- **learners**: Learner personal and academic information
- **applications**: Admission applications
- **documents**: Uploaded documents
- **attendance**: Daily attendance records
- **assessments**: Academic assessments and marks
- **classes**: Class/grade information

## Security Features

- JWT-based authentication with refresh tokens
- Password hashing with bcrypt (10 rounds)
- Role-based access control (RBAC)
- Input validation and sanitization
- SQL injection prevention via Sequelize
- XSS prevention with helmet
- CORS configuration
- Rate limiting (100 requests per 15 minutes)
- POPIA-compliant data handling

## Default Accounts

After first run, you can create accounts through the registration page. The system supports:
- Parent registration (self-service)
- School staff accounts (admin-created)
- Official accounts (admin-created)

## File Structure

```
mkhondo-isms/
├── backend/
│   ├── src/
│   │   ├── config/         # Database configuration
│   │   ├── controllers/    # API controllers
│   │   ├── middleware/       # Auth, upload, validation
│   │   ├── models/         # Sequelize models
│   │   ├── routes/         # API routes
│   │   ├── utils/          # Helpers, email
│   │   └── index.js        # Server entry
│   ├── Dockerfile
│   └── package.json
├── frontend/
│   ├── src/
│   │   ├── components/     # Reusable components
│   │   ├── context/        # Auth context
│   │   ├── pages/          # Page components
│   │   │   ├── parent/     # Parent portal
│   │   │   ├── school/     # School portal
│   │   │   └── officials/  # Officials portal
│   │   ├── utils/          # API utilities
│   │   └── App.js          # Routes
│   ├── public/
│   ├── Dockerfile
│   └── package.json
├── docker-compose.yml
├── SPEC.md
└── README.md
```

## Compliance

- ✅ South African Schools Act
- ✅ DBE National Admissions Policy
- ✅ POPIA (Protection of Personal Information Act)
- ✅ Inclusive Education Policy
- ✅ ECD National Framework

## Support

For technical support or inquiries:
- Email: support@mkhondo-isms.gov.za
- Phone: 017 801 0000

## License

This project is proprietary software developed for Mkhondo Local Municipality.

## Version

**Version**: 1.0.0  
**Release Date**: 2024  
**Developer**: Mkhondo Local Municipality IT Department

---

*Built with ❤️ for the learners of Mkhondo*
