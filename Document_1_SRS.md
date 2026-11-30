# DOCUMENT 1: SOFTWARE REQUIREMENTS SPECIFICATION (SRS)

**Project Name:** AI-Powered Fake Medicine Detection App  
**Version:** 1.0 (MVP Draft)  
**Status:** Draft — Awaiting Client Review  
**Prepared by:** Cline (Senior Expert Advisor)  
**Date:** 26 November 2026  
**Initial Market:** Pakistan  
**Framework:** Flutter (Android & iOS)  
**Languages (MVP):** English and Urdu  

---

> ⚠️ **IMPORTANT DISCLAIMER**  
> I am not a lawyer, doctor, pharmacist, or regulator. This document is a software engineering specification. Any topic involving legal, medical, regulatory, or security compliance is marked **"NEEDS SPECIALIST REVIEW"** and must be validated by a qualified professional before public launch.

---

## 1. PROJECT INTRODUCTION

### 1.1 Purpose
The AI-Powered Fake Medicine Detection App helps people, pharmacies, hospitals, healthcare professionals, manufacturers, distributors, and wholesalers verify medicines and identify suspicious or potentially counterfeit products. The system combines multiple verification methods and never depends on only one check (such as only a QR code, only a barcode, or only an AI image result).

### 1.2 Objectives
- Allow users to check whether medicine information matches trusted records.
- Help identify suspicious packaging.
- Verify manufacturers and batches.
- Detect duplicated QR codes and serial numbers (LATER).
- Check medicine recalls and safety alerts.
- Show a risk level with clear reasons (Low / Medium / High / Unknown).
- Allow users to report suspicious medicines (LATER).
- Connect users with verified pharmacies and companies (LATER).

### 1.3 Scope — What Is Included (MVP)
- Guest access for general public (no registration required).
- One simple admin account to manage data.
- QR code scanning and verification against trusted records.
- Barcode scanning and brand/manufacturer comparison.
- Medicine search by name, brand, manufacturer, registration number.
- Basic recall checking using curated official data.
- Basic rule-based risk assessment (0–100 score).
- Scan history (temporary for guests, saved for registered users).
- Downloadable PDF verification report after every scan.
- Basic safety alerts shown when a scanned medicine is affected.
- Minimal web admin panel to manage medicines, manufacturers, recalls, and data sources.
- English and Urdu language support.
- Data source and last update date shown to the user.

### 1.4 Scope — What Is NOT Included (MVP)
- Business user registration with admin approval (LATER).
- Separate dashboards for pharmacies, manufacturers, hospitals, etc. (LATER).
- Unique serial number verification (LATER).
- Batch verification (LATER).
- AI packaging analysis (LATER).
- Approved packaging reference database (LATER).
- Duplicate code detection (LATER).
- Push notifications and email alerts (LATER).
- Offline mode (LATER).
- Complaint and reporting system (LATER).
- Allergy profiles, interaction checking, dosage information (LATER — NEEDS SPECIALIST REVIEW).
- Pharmacy locator, price comparison, availability (LATER/FUTURE).
- Premium subscriptions and payments (LATER — NEEDS SPECIALIST REVIEW).
- Business API (FUTURE).
- Pashto language, voice search, chatbot (FUTURE).
- International expansion beyond Pakistan (FUTURE).

## 2. TARGET USERS AND USER ROLES

| Role | MVP Access | LATER Access | Notes |
|------|-----------|--------------|-------|
| General Public (Guest) | ✅ Scan, search, view reports, view alerts | ⬜ Register, save history across devices | No registration required in MVP |
| General Public (Registered) | ⬜ (LATER) | ✅ Saved history, delete option | Optional registration in MVP |
| Administrator | ✅ Minimal admin panel | ✅ Full dashboard | One simple admin account in MVP |
| Pharmacy | ⬜ (LATER) | ✅ Verified dashboard | Needs admin approval |
| Manufacturer | ⬜ (LATER) | ✅ Medicine/batch registration | Needs admin approval |
| Distributor / Wholesaler | ⬜ (LATER) | ✅ Business profile, batch info | Needs admin approval |
| Hospital | ⬜ (LATER) | ✅ Bulk verification, recall notifications | Needs admin approval |
| Healthcare Professional | ⬜ (LATER) | ✅ Detailed risk reports | Needs admin approval |

## 3. FEATURE PRIORITY LABELS

Every feature has one of three labels. Build **only** in label order:

- **[MVP]** — Needed for the first working version.
- **[LATER]** — Built after the MVP is tested and stable.
- **[FUTURE]** — Built only after real users, partners, and funding exist.

**Rule:** Do not build a LATER or FUTURE feature before the MVP is working and tested.

## 4. FUNCTIONAL REQUIREMENTS

### 4.1 Medicine Verification System (10 Layers)

| Layer | Feature | Label | Description |
|-------|---------|-------|-------------|
| 1 | QR Code Verification | MVP | Scan QR codes, compare with trusted records, show invalid or unregistered codes. |
| 2 | Barcode Verification | MVP | Scan barcodes, retrieve available information, compare brand and manufacturer. |
| 3 | Unique Serial Number | LATER | Manufacturers register serial numbers per package, link to batches. |
| 4 | Manufacturer Verification | MVP | Compare manufacturer details with trusted records. |
| 5 | Batch Verification | LATER | Compare batch numbers with manufacturer records, flag missing/inconsistent data. |
| 6 | AI Packaging Analysis | LATER | Analyze photos for design, logos, fonts, colours, print quality, spelling, damage, tampering, security features. |
| 7 | Approved Packaging Reference DB | LATER | Manufacturers/pharmacies/admins submit images, admin review, multiple packaging versions. |
| 8 | Recall Checking | MVP (basic) | Curated official recall info. Show affected batch, date, reason, safety instructions. |
| 9 | Supply-Chain Verification | FUTURE | Manufacturer → Distributor → Wholesaler → Pharmacy tracking. |
| 10 | Duplicate Code Detection | LATER | Detect repeated QR codes, duplicate serials, unusual scan patterns. Never flag legitimate repeat scans. |

**Important Rule:** If a medicine is not registered in the database, the app must say **UNKNOWN or INSUFFICIENT INFORMATION**, never "fake".

### 4.2 Risk Calculation Engine

| Requirement | Label | Description |
|-------------|-------|-------------|

### 4.4 DRAP Integration and Medicine Database

**DRAP** = Drug Regulatory Authority of Pakistan (primary official data source for Pakistan).

**Starting assumption:** All DRAP data items are **"Unverified"** until confirmed.

**Synchronization:**
- If no API or webhook exists, use scheduled checks.
- Keep sync logs and report failures.
- Always show data source and last update date to the user.

**MVP approach:** Work using manually curated official data plus manufacturer-submitted data. Do not assume DRAP provides an API.

### 4.5 Medicine Safety Features

| Feature | Label | Notes |
|---------|-------|-------|
| Interaction checking | LATER | Needs trusted medical database + pharmacist/doctor review. NEEDS SPECIALIST REVIEW. |
| Allergy profiles | LATER | User saves allergies, app compares with ingredients. NEEDS SPECIALIST REVIEW. |
| Dosage information | LATER | Only for verified medicines with reliable info. Never prescribe. NEEDS SPECIALIST REVIEW. |
| No diagnosis / no recommendations | All | Direct users to qualified professionals. |

### 4.6 Complaint and Reporting System

| Feature | Label | Notes |
|---------|-------|-------|
| Scan-based complaint flow | LATER | Analyze → calculate risk → prepare → attach evidence → user review → explicit approval → submit. |
| Submission to authority | LATER | Only if authority officially accepts email/form/API. Until confirmed: prepare PDF + contact details. |
| Manual complaints | LATER | Medicine name, brand, manufacturer, batch, pharmacy, description, photos. |

### 4.8 AI Chatbot and Voice Search

| Feature | Label | Notes |
|---------|-------|-------|
| AI chatbot (English + Urdu) | LATER | Explains results, risk scores, recalls, complaint process. |
| Chatbot for interactions/allergies | LATER | After safety review. NEEDS SPECIALIST REVIEW. |
| Pashto chatbot / voice search | FUTURE | After accuracy testing. |
| Voice search (English + Urdu) | LATER | Capture voice → text → search → confirm similar names. |

**Chatbot rules:** Never diagnose, prescribe, guarantee authenticity, or replace healthcare professionals.

### 4.9 Medicine Search

| Feature | Label | Description |
|---------|-------|-------------|
| Search by name, brand, manufacturer, registration number | MVP | Autocomplete, medicine details, safety notices, data update dates. |
| Search by batch number and filters | LATER | |

### 4.10 Digital Verification Report

| Feature | Label | Description |
|---------|-------|-------------|
| Downloadable PDF after every scan | MVP | Medicine name, brand, manufacturer, batch/serial, QR/barcode status, risk score/level, passed/failed checks, date/time, unique report reference number. |
| AI packaging analysis in report | LATER | |
| Download, save, share, open from history | MVP | |

**Note:** This is a digital verification report, NOT an official government certificate. Do not create authentication certificates.

### 4.11 Scan History and Offline Mode

| Feature | Label | Description |
|---------|-------|-------------|
| Scan history | MVP | Registered users: saved, cross-device, delete option. Guests: temporary with notice. |

### 4.13 Payment and Subscription System

| Feature | Label | Notes |
|---------|-------|-------|
| Freemium model | LATER | Free: unlimited QR/barcode scanning, basic verification, guest access, public safety reporting. Premium: advanced features. |
| Payment methods (Pakistan) | LATER | JazzCash, Easypaisa, debit/credit cards, bank transfer — each needs merchant account. |
| Plans | LATER | Monthly and yearly. |
| Payment verification | LATER | Never activate premium from screenshot alone. Verify through authorized records/merchant integration. |
| Refunds | LATER | Follow published refund policy. NEEDS SPECIALIST REVIEW. |

### 4.14 Business API

| Feature | Label | Notes |
|---------|-------|-------|
| Secure API for verified partners | FUTURE | Medicine lookup, QR/barcode/batch verification, manufacturer lookup, recall checking, risk assessment, report retrieval. |

### 4.15 Manufacturer Partnership Program

| Feature | Label | Notes |
|---------|-------|-------|
| Manufacturer registration of medicines, batches, serials, QR codes | LATER | Approved manufacturers only. |
| Packaging reference image upload | LATER | Admin review required. |
| Suspicious product reports | LATER | Manufacturers receive reports. |
| Cold-start plan | LATER | Target 3–5 pilot manufacturers, free registration during pilot, start with batch-level registration. |

### 4.16 Public Transparency Dashboard


## 5. NON-FUNCTIONAL REQUIREMENTS

| Category | Requirement | Label | Details |
|----------|-------------|-------|---------|
| Security | Encryption in transit | MVP | HTTPS/TLS for all API communication. |
| Security | Encryption at rest | LATER | Encrypt sensitive data in database. |
| Security | Secure login and password protection | MVP | Basic authentication for admin and registered users. |
| Security | Multi-factor authentication | LATER | Required for admins and business accounts. Optional for general users. |
| Security | Role-based access control | MVP | Basic role separation (guest vs admin). |
| Security | Secure API authentication | LATER | API keys or OAuth for business API. |
| Security | Secure cloud evidence storage | LATER | Complaints and evidence stored securely. |
| Security | Audit logs | LATER | Track important actions. |
| Security | Rate limiting | LATER | Prevent abuse. |
| Security | Backup and recovery | LATER | Regular backups. |
| Security | Data deletion and consent | LATER | Users can delete data; consent management. |
| Performance | App works on low-end Android phones | MVP | Optimize for limited RAM and storage. |
| Performance | Scan result response time | MVP | Under 5 seconds for database lookup (online). |
| Reliability | Offline scan history | MVP | Guest history stored locally. |
| Usability | Urdu right-to-left layout | MVP | Full UI supports Urdu RTL. |
| Usability | Accessibility | MVP | Clear text, icons, colour + text labels (never colour alone). |

## 6. SECURITY REQUIREMENTS

1. **Secure login and password protection** — Passwords hashed using industry-standard algorithms (bcrypt or Argon2).
2. **Multi-factor authentication** — Required for admins and business accounts (LATER). Optional for general users.
3. **Role-based access control** — Different permissions for guest, registered user, pharmacy, manufacturer, admin.
4. **Secure API authentication** — API keys or OAuth for business integrations (LATER).
5. **Encryption in transit** — All communication over HTTPS.
6. **Encryption at rest** — Sensitive data encrypted in database (LATER).
7. **Secure cloud evidence storage** — Complaint photos and documents stored securely with access controls (LATER).
8. **Audit logs** — Record who did what and when (LATER).
9. **Rate limiting** — Prevent brute force and API abuse (LATER).
10. **Backup and recovery** — Regular automated backups (LATER).
11. **Data deletion controls** — Users can request data deletion (LATER).

## 7. EXTERNAL INTEGRATIONS

| Integration | Purpose | Label | Status |
|-------------|---------|-------|--------|
| DRAP (Drug Regulatory Authority of Pakistan) | Primary official medicine data source | MVP | Unverified — needs investigation |
| Flutter QR/Barcode scanner package | Scanning | MVP | To be selected |
| Push notification service | Safety alerts | LATER | To be selected (free tier) |
| Email service | Safety alerts, reports | LATER | To be selected |
| Map provider | Pharmacy locator | LATER | Free tier |
| AI service (Python) | Packaging analysis | LATER | TensorFlow Lite or cloud AI |

## 8. DRAP DATA AVAILABILITY TABLE

| Data Item | Source | Status | Notes |
|-----------|--------|--------|-------|
| Medicine registration records | DRAP | Unverified | Starting assumption |
| Manufacturer records | DRAP | Unverified | |
| Recall information | DRAP | Unverified | |
| Public datasets | DRAP | Unverified | |
| APIs or webhook | DRAP | Unverified | |
| Partnership options | DRAP | Unverified | |
| Barcode data | Manufacturer / Official | Unverified | |
| QR information | Manufacturer | Unverified | |

## 9. DATABASE REQUIREMENTS

- **Type:** Relational database (PostgreSQL recommended via Supabase or Firebase).
- **Security:** Row-level security, encrypted connections.
- **Backup:** Automated daily backups.

## 10. CONSTRAINTS

1. **Do not build everything at once.** MVP first.
2. **Build one module at a time.**
3. **No fake or placeholder verification results in production.**
4. **Never claim an AI image alone proves a medicine is fake or genuine.**
5. **Never treat missing data as proof of counterfeiting.**
6. **Use official and authorized data sources only.**
7. **Do not invent API availability, medicine records, partnerships, or approvals.**
8. **Keep a clear distinction between prototype and production-ready medical safety product.**
9. **No online ordering in pharmacy features.**
10. **No expiry tracking in MVP.**

## 11. ASSUMPTIONS

1. The initial market is Pakistan; international expansion is FUTURE.
2. DRAP may not provide a public API; manual curated data will be used for MVP.
3. One simple admin account is sufficient for MVP.
4. Guest users can scan without registration; history is temporary/local only.
5. The app is a verification aid, not a medical device or government certificate.

## 12. ACCEPTANCE CRITERIA (MVP)

| # | Criterion | Pass/Fail |
|---|-----------|-----------|
| 1 | General public can use app as guest without registration. | ☐ |
| 2 | QR code scan returns valid/invalid/unregistered status against trusted records. | ☐ |
| 3 | Barcode scan retrieves brand and manufacturer info. | ☐ |
| 4 | Manufacturer verification compares details with trusted records. | ☐ |
| 5 | Medicine search by name, brand, manufacturer, registration number works. | ☐ |
| 6 | Basic recall check shows affected medicine, batch, date, reason, safety instructions. | ☐ |
| 7 | Risk score 0–100 with level (Low/Medium/High/Unknown) is displayed. | ☐ |
| 8 | Every result shows reasons, passed/failed checks, missing info, next action. | ☐ |
| 9 | Unregistered medicine shows "UNKNOWN / INSUFFICIENT INFORMATION", never "fake". | ☐ |
| 10 | Scan history stored locally for guests; saved across devices for registered users. | ☐ |
| 11 | PDF verification report generated after every scan with unique reference number. | ☐ |
| 12 | Critical safety warning shown when scanned medicine is affected by recall. | ☐ |
| 13 | App supports English and Urdu (RTL layout for Urdu). | ☐ |
| 14 | Data source and last update date shown to user. | ☐ |
| 15 | Minimal admin panel can manage medicines, manufacturers, recalls, data sources. | ☐ |
| 16 | App works on low-end Android phones. | ☐ |
| 17 | No colour-only indicators; icons and text labels used with colours. | ☐ |
| 18 | No fake/placeholder verification results. | ☐ |
6. Logo provided by client (Stitch project path noted).
7. Flutter is the chosen mobile framework.
11. **No SMS alerts.**
12. **SMS alerts are NOT part of this project.**
- **Data retention:** User scan history retained per privacy policy; complaints retained per legal requirements.
- **Sync logs:** Track all DRAP synchronization attempts and failures.
| Ingredients data | Manufacturer / Official | Unverified | |

**Rule:** All DRAP items start as "Unverified." The MVP works using manually curated official data plus manufacturer-submitted data until DRAP API/partnership is confirmed.
| Payment gateway | Subscriptions | LATER | JazzCash, Easypaisa, cards (Pakistan) |
| PDF generation | Verification reports | MVP | Flutter PDF package |
12. **Consent management** — Clear consent for data collection, especially complaints and allergy data (LATER).

> **NEEDS SPECIALIST REVIEW:** Full security and privacy requirements must be reviewed by a cybersecurity specialist before public launch.
| Privacy | Protect complaints and allergy profiles | MVP | NEEDS SPECIALIST REVIEW before launch. |
| Privacy | No personal data sold | All | Strict privacy policy. |
| Feature | Label | Notes |
|---------|-------|-------|
| Anonymized statistics | FUTURE | Total scans, suspicious scans, confirmed cases, recalls, complaint stats. Reviewed before publishing. |

### 4.17 Education Centre

| Feature | Label | Notes |
|---------|-------|-------|
| Short articles (English + Urdu) | LATER | Spotting suspicious packaging, checking registration, batch, expiry, recalls, reporting, safe storage. |
| Pashto, videos, illustrations | FUTURE | |
| Offline mode | LATER | Download data while online, scan with limited local checks. |
| Offline screen warning | LATER | Show "Offline - Limited Verification" + last data update date. Warn recalls after that date may be missing. |
| Sync pending records | LATER | When internet returns. |

### 4.12 Admin Dashboard

| Feature | Label | Description |
|---------|-------|-------------|
| Minimal web admin panel | MVP | Manage medicines, manufacturers, recalls, data sources. |
| Full dashboard | LATER | User management, business verification, packaging approval, DRAP sync monitoring, complaint management, AI monitoring, risk rule management, notifications, analytics, security monitoring, admin roles, audit logs. |
| Payment/subscription management | LATER | With payments. |
| Public transparency statistics | FUTURE | |
| Evidence storage | LATER | Secure cloud storage with user permission only. |
| Tracking statuses | LATER | Submitted, received by authority, under investigation, resolved, closed. |

### 4.7 Medicine Safety Alerts

| Feature | Label | Notes |
|---------|-------|-------|
| Critical warnings on scan | MVP | Show when affected medicine is scanned. |
| Push notifications / email | LATER | Recalls, banned medicines, emergency announcements. |
| SMS alerts | ❌ | NOT part of this project. |
| Show issuing authority and publication date | All | Required for every alert. |
| Rule-based score 0–100 | MVP | Based on verification rules and trusted databases. |
| Risk categories | MVP | 0–30: Low risk; 31–60: Medium risk; 61–100: High risk; UNKNOWN/INSUFFICIENT INFORMATION. |
| Show score, level, reasons, passed/failed checks, missing info, next action | MVP | Every result must show all these fields. |
| AI results added to risk | LATER | Later versions add AI predictions to the score. |
| AI confidence ≠ risk score | All | Never confuse AI confidence with overall risk score. Never guarantee authenticity. |

### 4.3 Medicine Database

| Field | Source | MVP | Notes |
|-------|--------|-----|-------|
| Medicine name | Official / Manufacturer | ✅ | Required |
| Brand name | Official / Manufacturer | ✅ | Required |
| Generic name | Official / Manufacturer | ⬜ | Where available |
| Manufacturer | Official / Manufacturer | ✅ | Required |
| Registration number | Official (DRAP) | ✅ | Where available |
| Batch information | Manufacturer | ⬜ | Where available |
| Barcode | Official / Manufacturer | ✅ | Where available |
| QR information | Manufacturer | ✅ | Where available |
| Approved packaging references | Manufacturer / Admin | ⬜ | LATER |
| Recall status | Official (DRAP) | ✅ | Basic curated data |
| Ingredients | Official / Manufacturer | ⬜ | Where available (NEEDS SPECIALIST REVIEW for dosage) |
| Data source | System | ✅ | Official, manufacturer-provided, or third-party |
| Last update date | System | ✅ | Shown to user |