# Vidyanta College student portal: system overview

Vidyanta College is fictional. This is the "as built" description the IT office wrote for you, plus a snapshot of the
real configuration files with secrets removed (`config/`). Treat it like a real system: everything you claim should
point at a line in these files or a fact on this page.

## Why you are here

Exams start in three weeks. In the last two months the IT office saw about 300 failed admin logins from overseas
addresses in one night (September), and a faculty member's laptop was stolen with the portal still logged in
(October). The principal wants a threat model and a hardening plan the one developer can carry out before exams.

## Who uses the portal

| Role | How many | What they can do |
|---|---|---|
| Student | about 1,480 | Read notices, see their own marks and fee receipts, upload assignments (PDF or DOCX up to 20 MB), edit their phone number |
| Faculty | 40 | Post notices, enter marks for their courses, download assignment uploads, export class lists as CSV |
| Admin (IT office) | 3 | Manage accounts, reset passwords, export all student records, read the audit log |
| PayRail (payment gateway, external) | - | Takes fee payments and calls the portal back with the result |

## Data the portal holds

| Data | Example fields | Where | Notes |
|---|---|---|---|
| Student profiles | name, roll number, date of birth, phone, guardian phone, address | PostgreSQL `students` | Personal data of minors and adults |
| Marks | course, internal and exam marks | PostgreSQL `marks` | Integrity matters most |
| Fee records | receipt number, amount, PayRail reference (no card data) | PostgreSQL `fees` | Status is set by the PayRail webhook |
| Passwords | bcrypt hashes | PostgreSQL `users` | See `BCRYPT_COST` |
| Sessions | session ID, user ID, expiry | Redis | See `SESSION_TTL_DAYS` |
| Assignment files | uploaded PDF or DOCX | `/srv/portal/uploads` on the server | Saved as `/uploads/2026/<roll number>-<course code>.pdf` |
| Backups | nightly database dump | Object storage bucket `vidyanta-backups` | See `config/backup.sh` |
| Logs | nginx access log, application log | Server disk | See `LOG_LEVEL`, `LOG_RETENTION_DAYS` |

## Components (as built)

1. **Browsers and phones**: students and faculty on campus Wi-Fi, home broadband or mobile data.
2. **nginx** reverse proxy on the server (ports 80 and 443): serves the web app, passes `/api/` and `/admin/` to the
   portal API, and serves `/uploads/` straight from disk.
3. **Portal API**: Node.js and Express in a Docker container on port 3000.
4. **PostgreSQL 13** in a Docker container.
5. **Redis** in a Docker container, for sessions.
6. **Admin panel** at `/admin/` on the same domain, password login.
7. **MailDrift** (email service, external): password-reset emails, sent with an API key kept in the server's `.env`.
8. **PayRail** (payment gateway, external): students are redirected there to pay; PayRail then calls
   `POST /api/payments/webhook` with the result.
9. **Backup job**: `config/backup.sh` from cron at 02:00 every night, to the object storage bucket.
10. **SSH**: two IT staff members manage the server over SSH.

Everything except MailDrift, PayRail and the bucket runs on **one rented server** (Ubuntu with Docker).

## Data flows (numbered as in the diagram)

| Flow | From | To | What |
|---|---|---|---|
| F1 | Student or faculty browser | nginx | Pages and API calls (HTTPS, and plain HTTP on port 80) |
| F2 | nginx | Portal API | Requests passed on, plain HTTP on the same server |
| F3 | Portal API | PostgreSQL | SQL |
| F4 | Portal API | Redis | Session reads and writes |
| F5 | Portal API | Uploads folder | Saves uploaded files |
| F5b | Uploads folder | nginx, then any browser | `/uploads/` served directly from disk |
| F6 | Portal API | MailDrift | Password-reset emails (API key) |
| F7 | Student browser | PayRail | Fee payment (redirect) |
| F8 | PayRail | Portal API | Payment result webhook |
| F9 | Backup job | Object storage bucket | Nightly dump |
| F10 | IT staff laptop | sshd on the server | Server management |
| F11 | Admin browser | nginx `/admin/` | Admin panel |

## What the IT office told you

- "A student found last month that other students' assignments open if you guess the address."
- "PayRail support told us to check the `X-PayRail-Signature` header on the webhook. The developer left a TODO."
- "We opened port 3000 in June to test something, and 5432 for a reporting tool. Both were meant to be temporary."
- "Restores from the backup have never been tested."
- "The dependencies were last updated in March 2025."

## Limits for your plan

- One developer, about 40 hours before exams. Free tools only.
- The portal must stay up during exams: risky changes need a test window and a way back.
- Out of scope: the college Wi-Fi and email servers, PayRail's and MailDrift's own systems, physical security
  (except the stolen-laptop lesson).
