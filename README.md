# ICMS 2.0 - Intelligent College Management System

![ICMS Logo](https://img.shields.io/badge/ICMS-2.0-6366F1?style=for-the-badge&logo=graduation-cap&logoColor=white)
![.NET](https://img.shields.io/badge/.NET-8.0-512BD4?style=flat-square&logo=dotnet)
![React](https://img.shields.io/badge/React-18-61DAFB?style=flat-square&logo=react)
![TypeScript](https://img.shields.io/badge/TypeScript-5.0-3178C6?style=flat-square&logo=typescript)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-4169E1?style=flat-square&logo=postgresql)

**ICMS 2.0** is a modern, scalable University ERP built for data integrity and high-performance academic management. It follows an Indian university Odd/Even semester system and enforces strict architectural patterns to prevent data duplication.

---

## 🏛️ Architectural Highlights

### 1. Master Course Engine
- **Global Master Course Registry** — a single source of truth for all courses across departments
- Departments "subscribe" to master courses instead of creating duplicates

### 2. Atomic Curriculum Builder
- ACID transactions ensure full Program → Years → Semesters → Courses creation is atomic
- Either the entire curriculum exists perfectly, or nothing changes

### 3. Data Accountability
- **Audit Logs** — every critical action is permanently recorded with `Who`, `When`, `What`, and `Why`
- **Global Soft Deletes** — academic history is never physically deleted; all deletions are logical

### 4. Role-Based Access Control (RBAC)
- **6 Roles:** SuperAdmin, Admin, Faculty, Student, Parent, DeptAdmin, ExamController
- Role-based API authorization and frontend route protection

---

## 🛠️ Tech Stack

| Layer | Technology |
|---|---|
| Backend | .NET 8, ASP.NET Core Web API, EF Core 8, MediatR, PostgreSQL |
| Frontend | React 18, TypeScript 5, Tailwind CSS, Zustand, Lucide React, Vite |
| Auth | JWT + Refresh Tokens, BCrypt |
| DevOps | Docker Compose |

---

## 📦 Modules

### Backend API Controllers (22 Total)

| Module | Key Features |
|---|---|
| **Authentication** | Login, Register, JWT Refresh |
| **Students** | CRUD, Enrollment, Program/Semester context |
| **Faculty** | CRUD, Department assignment |
| **Courses** | Master course registry, subscriptions |
| **Academics** | Program + Curriculum builder (atomic) |
| **Semesters** | Odd/Even system, program-linked |
| **Attendance** | Mark, QR code, detention list, lock/unlock, CSV upload |
| **Results** | Marks entry, GPA calc, rank list, SGPA, mark sheet |
| **Academic Calendar** | Events, holidays, deadlines per semester |
| **Examinations** | Exam scheduling, seating arrangement, hall tickets |
| **Assignments** | Create, submit, grade |
| **Backlogs** | Track, clear, promotion eligibility |
| **Leave** | Faculty/student leave requests, approval workflow |
| **Attendance Correction** | Request + approve corrections |
| **Notice Board** | Announcements with pinning, categories |
| **Fee Structure** | Department-wise fee config, late-fine calc |
| **Revaluation** | Request, track, approve revaluation |
| **Analytics** | SGPA/CGPA trends, attendance, workload, department comparison |
| **Payments** | Fee payments, history |
| **Timetable** | Academic schedules |
| **Notifications** | In-app notifications |
| **Dashboard** | Role-based stats, charts, quick actions |

### Frontend Pages

| Page | Route | Access |
|---|---|---|
| Dashboard | `/dashboard` | All |
| Students | `/students` | Admin, Faculty |
| Faculty | `/faculty` | Admin |
| Courses | `/courses` | All |
| Academics | `/academics` | Admin |
| Academic Calendar | `/calendar` | All |
| Attendance | `/attendance` | All |
| Results | `/results` | All |
| Examinations | `/examinations` | Admin, Faculty, SuperAdmin, ExamController |
| Assignments | `/assignments` | All |
| Backlogs | `/backlogs` | Admin, Faculty, SuperAdmin, DeptAdmin |
| Leave | `/leave` | All |
| Notice Board | `/noticeboard` | All |
| Fees | `/fees` | Admin, Student, SuperAdmin |
| Analytics | `/analytics` | Admin, Faculty, SuperAdmin, DeptAdmin |
| Payments | `/payments` | Admin, Student |
| Timetable | `/timetable` | All |
| Settings | `/settings` | All |

### UI Features
- 🌙 **Dark/Light mode** toggle with persistent preference
- 📱 Responsive sidebar with collapsible navigation
- 🔍 Global search
- 🔔 Notification panel
- 📊 Dashboard with role-based widgets

---

## 🚀 Getting Started

### Prerequisites
- **.NET 8 SDK** (Backend)
- **Node.js 20+** (Frontend)
- **PostgreSQL** (or Docker)

### Installation

#### 1. Database Setup
```bash
cd icms-backend
dotnet ef database update --project src/ICMS.Infrastructure --startup-project src/ICMS.API
```

#### 2. Run Backend
```bash
dotnet run --project src/ICMS.API
```
*API: `http://localhost:5000` — Swagger: `/swagger`*

#### 3. Run Frontend
```bash
cd icms-frontend
npm install
npm run dev
```
*App: `http://localhost:5173`*

### Default Users
| Role | Email | Password |
|---|---|---|
| Admin | `admin@icms.edu` | `admin123` |
| Student | `student@icms.edu` | `student123` |
| Faculty | `faculty@icms.edu` | `faculty123` |

---

## 📦 Docker Support

```bash
docker-compose up -d
```

---

## 🔒 Security
- **Auth:** JWT with Refresh Tokens
- **Passwords:** BCrypt Hashing
- **Safety:** Global Exception Handling & Input Validation
- **RBAC:** Role-based API + frontend route guards

---

## 🏗️ Architecture

```
icms-backend/
├── src/
│   ├── ICMS.API/           # Controllers, Middleware
│   ├── ICMS.Application/   # CQRS Handlers, DTOs
│   ├── ICMS.Domain/        # Entities, Enums, Interfaces
│   └── ICMS.Infrastructure/# EF Core, DbContext, Migrations

icms-frontend/
├── src/
│   ├── components/         # Reusable UI components
│   ├── hooks/              # React Query API hooks
│   ├── pages/              # Route page components
│   ├── store/              # Zustand state stores
│   ├── services/           # API client
│   └── types/              # TypeScript interfaces
```

---

**ICMS 2.0** — Built for Data Integrity.
