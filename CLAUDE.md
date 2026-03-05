# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Legal CRM System (crm-aboga) - A full-stack legal practice management application for managing clients, cases, documents, calendar events, and billing.

**Current Status:** Pre-implementation (architecture phase). The `.github/instructions/inst.instructions.md` file contains the complete implementation plan.

## Tech Stack

- **Runtime:** Bun
- **Framework:** Hono (REST API)
- **Language:** TypeScript (strict mode)
- **ORM:** Drizzle with PostgreSQL
- **Validation:** Zod
- **Auth:** JWT + bcrypt (12 salt rounds)
- **Testing:** Vitest

## Code Style Rules

- Use async/await only (no .then)
- Use named exports (no default exports)
- One responsibility per function
- No logic inside routes, only in services
- All input must be validated with Zod
- No SQL queries outside Drizzle
- No magic numbers (use constants)
- Use camelCase for variables and functions
- Use snake_case for database columns
- Use kebab-case for file names


## Commands

```bash
bun run dev              # Start development server
bun test                 # Run unit tests
bun test:integration     # Run integration tests
bun run build            # Build for production
```

## Architecture

### Layered Structure
```
API Layer (Hono + Middleware) → Module Layer → Data Layer (Drizzle + PostgreSQL)
```

### Module Pattern
Each module in `src/modules/` follows the same structure:
- `*.routes.ts` - Route definitions
- `*.handlers.ts` - Request handlers
- `*.service.ts` - Business logic
- `*.schemas.ts` - Zod validation schemas

**Flow:** Routes → Handlers → Services → Database

### Core Modules
- **auth** - JWT authentication, user registration/login, token refresh
- **clients** - Client CRUD, contact management
- **cases** - Case management with status workflow
- **documents** - File upload with versioning
- **calendar** - Events and appointments
- **billing** - Time entries, invoices, payments

## Database

PostgreSQL with Drizzle ORM. Core tables: users, clients, cases, documents, events, time_entries, invoices, invoice_items, payments.

All tables use UUID primary keys and include `created_at`/`updated_at` timestamps.

## Naming Conventions

- Table names: snake_case plural (users, case_files)
- Files: kebab-case
- Functions: camelCase

## Database Migrations

- All schema changes must use Drizzle migrations
- Never modify production tables directly


## Security Configuration

- JWT access tokens: 15 minutes expiry
- JWT refresh tokens: 7 days expiry
- Password hashing: bcrypt with 12 salt rounds
- Rate limiting: 100 requests/min per IP
- User roles: admin, attorney, paralegal, staff

## API Routes

All routes prefixed with `/api`:
- `/auth/*` - Authentication endpoints
- `/clients/*` - Client management
- `/cases/*` - Case file management
- `/documents/*` - Document handling
- `/calendar/events/*` - Calendar events
- `/billing/time-entries/*`, `/billing/invoices/*`, `/billing/payments/*` - Billing

## Implementation Order

1. Core Infrastructure (project setup, DB connection)
2. Auth Module
3. Clients Module
4. Cases Module
5. Documents Module
6. Calendar Module
7. Billing Module
8. Tests & Documentation


## Error Handling

- All errors must be returned as JSON
- Use consistent error format:
  { error: string, details?: any }
- Never throw raw database errors to the client


## Agent Rules

- Do not invent features outside this spec
- Follow implementation plan in inst.instructions.md strictly
- Ask before adding new dependencies
