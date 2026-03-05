# ⚖️ CRM Aboga - Legal Practice Management API

Backend API for managing a law firm's operations including clients, cases, documents, calendar events, and billing.

---

## 🚀 Tech Stack

- **Runtime:** Bun
- **Framework:** Hono (REST API)
- **Language:** TypeScript (strict)
- **ORM:** Drizzle ORM (PostgreSQL)
- **Validation:** Zod
- **Auth:** JWT (access + refresh tokens) + bcrypt
- **Testing:** Vitest
- **Database:** PostgreSQL (Docker)

---

## 📦 Features

### Authentication
- JWT-based authentication
- Refresh token rotation
- First-user setup endpoint
- Role-based access: `admin`, `attorney`, `staff`

### Clients
- CRUD clients
- Soft delete support

### Cases
- Case management with status workflow
- Case types
- Timeline activities

### Documents
- File upload
- Automatic versioning
- Download & delete
- Configurable upload directory

### Calendar
- Events linked to cases
- Reminders
- Event types (hearing, meeting, deadline, etc.)

### Billing
- Time entries
- Invoice generation
- Automatic calculations
- Payment tracking
- Invoice statuses (draft, sent, paid, overdue, etc.)

---

## 🛠️ Setup

### 1️⃣ Install dependencies
```bash
bun install
2️⃣ Environment variables
Create .env file:

PORT=8080
NODE_ENV=development

DATABASE_HOST=localhost
DATABASE_PORT=5432
DATABASE_NAME=legal_crm
DATABASE_USER=postgres
DATABASE_PASSWORD=your_password

JWT_SECRET=your_jwt_secret_min_32_chars
JWT_REFRESH_SECRET=your_refresh_secret_min_32_chars

UPLOAD_DIR=./uploads
CORS_ORIGIN=http://localhost:3000

🐘 Database (Docker)
docker compose up -d
📄 Migrations
bun run db:generate
bun run db:migrate
▶️ Run Server
bun run dev
API runs at:

http://localhost:8080
🔐 First Admin Setup
POST /api/auth/setup
Body:

{
  "email": "admin@example.com",
  "password": "securepassword",
  "firstName": "Admin",
  "lastName": "User"
}
📌 Main API Routes
Auth
POST /api/auth/login

POST /api/auth/register (admin only)

POST /api/auth/refresh

Clients
GET /api/clients

POST /api/clients

Cases
GET /api/cases

POST /api/cases

Documents
POST /api/documents

GET /api/documents/:id/download

Calendar
GET /api/calendar/events

POST /api/calendar/events

Billing
POST /api/billing/time-entries

POST /api/billing/invoices

POST /api/billing/payments

🧪 Testing
All protected routes require:

Authorization: Bearer <access_token>
Recommended tool:

Bruno / Postman / Insomnia

🏗 Architecture
Routes → Handlers → Services → Database
Each module follows:

*.routes.ts
*.handlers.ts
*.service.ts
*.schemas.ts

📌 Notes
Access tokens are short-lived (15 min)

Refresh tokens stored in DB

Upload directory configurable

UUID used as primary keys

Soft delete supported on clients

📜 License
Private / Internal use