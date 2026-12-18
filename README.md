# Vidyanta Student Portal — Threat Model & Hardening Plan

**EdVyro Cyber Security · Task 1 (`edvyro-cyber-security-task-1`)**  
**System snapshot:** As built on **30 Nov 2026** (fictional practice environment)

## Overview

This folder contains the complete threat model, risk register, and prioritized pre-exam hardening plan for the **Vidyanta Student Portal** (`vidyanta-portal-api` v2.3.0), built around the system description in `system/portal-overview.md` and the configuration files in `config/`.

With final exams starting in three weeks, the plan prioritizes stopping immediate unauthenticated exposure and fraud paths first, then sequencing authentication, upload, runtime, and recovery fixes into a **39.5-hour, 4-phase schedule** executable by a single developer without exam-week downtime.

## Key Deliverables

| Deliverable | Path | Summary |
|---|---|---|
| **Threat Model Report (PDF)** | `threat-model.pdf` | 5-page report: scope & assumptions, embedded diagram, trust boundaries (`TB1`–`TB6`), assets (`A1`–`A9`), entry points (`EP1`–`EP6`), detailed Threat Cards `T1`–`T5`, hardening schedule, residual risks, and sign-off. |
| **Threat Model Report (Word)** | `threat-model.docx` | Editable Word version built from `templates/threat-model-template.docx` with grey guidance removed and the diagram embedded. |
| **Threat Model Diagram** | `diagram/threat-model-diagram.svg`<br>`diagram/threat-model-diagram.png`<br>`diagram/threat-model-diagram.mmd` | Vector SVG, high-res PNG, and Mermaid source showing external entities, processes, data stores, Host Docker daemon, flows `F1`–`F17`, trust boundaries `TB1`–`TB6`, entry points `EP1`–`EP6`, legend, and `30 Nov 2026` date. |
| **Risk Register & Hardening Plan** | `risk-register.xlsx` | Complete workbook: 9 assets (`A1`–`A9`), 21 STRIDE-classified threats (`R-01`–`R-21`) with file-and-line evidence, Heat Map, STRIDE coverage (`4S / 3T / 2R / 6I / 3D / 3E`), Top 10 priorities, and 18 prioritized hardening controls with lab-only verification checks. |
| **Completion Checklist** | `checklist.md` | Task 1 passing criteria checklist. |

## Summary of Findings

- **Risk distribution (21 threats across all 6 STRIDE categories):** 4 Critical, 8 High, 7 Medium, 2 Low.
- **Top 5 risks:**
  1. `R-03` (**25 Critical**, Information disclosure): Nightly PostgreSQL dumps uploaded unencrypted with `--acl-public` to `s3://vidyanta-backups/` (`config/backup.sh:5`).
  2. `R-04` (**25 Critical**, Tampering / Information disclosure): PostgreSQL port `5432` exposed globally in UFW and Docker Compose with a weak hardcoded password (`config/ufw-status.txt:10`, `config/docker-compose.yml:17,19`).
  3. `R-05` (**20 Critical**, Spoofing): `PAYRAIL_WEBHOOK_VERIFY=false` lets anyone forge fee payment callbacks on `/api/payments/webhook` (`config/app.env.example:22`, `system/portal-overview.md:72`).
  4. `R-06` (**20 Critical**, Elevation of privilege): Host `/var/run/docker.sock` mounted into the `api` container running as `root` (`config/docker-compose.yml:10`, `config/Dockerfile:7`).
  5. `R-07` (**16 High**, Spoofing): Default placeholder `SESSION_SECRET` lets attackers forge valid session cookies (`config/app.env.example:8`).

## Threat Model Diagram

![Vidyanta Student Portal Threat Model Diagram](diagram/threat-model-diagram.png)

## Submission Repository

Public link for review: https://github.com/Manthan131106/Threat

Contains [`threat-model.pdf`](threat-model.pdf), [`threat-model.docx`](threat-model.docx), [`risk-register.xlsx`](risk-register.xlsx), [`diagram/`](diagram/), and [`checklist.md`](checklist.md).
