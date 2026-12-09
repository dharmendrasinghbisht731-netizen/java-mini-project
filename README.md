# MediCare Hub — Online Medical Management System

A Core Java desktop application built with **Java Swing**, **JDBC (MySQL 8 / Embedded H2)**, and **MongoDB** using a clean polyglot persistence architecture.

## Architecture Overview

- **Core Java & Swing UI (`com.medicare.ui`)**
  - Modern healthcare theme (`Theme.java`), role-based navigation (`MainFrame.java`), login & patient self-registration (`LoginFrame.java`).
  - Dashboards & modules for **Overview KPIs**, **Online Pharmacy & Cart**, **Medicine Inventory**, **Doctor Appointments**, **Digital E-Prescriptions & Patient EHR**, and **Admin Users & Audit Logs**.
- **JDBC Relational Layer (`com.medicare.dao` + `JdbcConnectionManager`)**
  - Stores structured, transactional entities: `users`, `suppliers`, `medicines`, `appointments`, `orders`, `order_items`.
  - Uses ACID database transactions (`setAutoCommit(false)` / `commit()` / `rollback()`) when placing orders and decrementing medicine stock.
  - Configured in `config.properties`: supports **MySQL 8** (`mysql-connector-j-8.4.0.jar`) and automatically falls back to **Embedded H2 (MySQL compatibility mode)** if MySQL credentials/database aren't configured yet.
- **MongoDB Document Layer (`com.medicare.dao` + `MongoConnectionManager`)**
  - Uses the official MongoDB Java Driver (`mongodb-driver-sync-5.2.1.jar`, `bson-5.2.1.jar`) for schema-flexible healthcare documents:
    - `prescriptions`: Digital E-Prescriptions with embedded medicine dosage arrays.
    - `medical_records`: Patient Electronic Health Records (blood group, allergies, chronic conditions, vitals, clinical notes).
    - `audit_logs`: Real-time security and activity events.
  - Connects to `mongodb://localhost:27017` (`medicare_nosql` database) when `mongod` is running, and automatically falls back to a local BSON-JSON document store in `data/mongo_fallback/` if `mongod` is offline.

## Demo Login Credentials

| Role | Username | Password |
| :--- | :--- | :--- |
| Administrator | `admin` | `admin123` |
| Doctor | `dr.sharma` | `doctor123` |
| Pharmacist | `pharma.raj` | `pharma123` |
| Patient | `patient.ananya` | `patient123` |

*(You can also use the one-click Quick Demo buttons on the login screen or register a new Patient account.)*

## How to Run

1. Double-click **`run.bat`** (or run from Command Prompt / PowerShell inside this folder):
   ```bat
   build.bat
   run.bat
   ```
2. Optional — To connect to your local MySQL 8 or MongoDB server:
   - Edit `config.properties` with your MySQL `root` password (and optionally run `sql/schema.sql`).
   - Start `mongod` on port `27017`; the app will automatically connect to live MongoDB.
