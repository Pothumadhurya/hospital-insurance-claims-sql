-- ============================================
-- FILE: 01_create_tables.sql
-- PURPOSE: Create all 5 tables
-- RUN THIS FIRST before anything else
-- DATABASE: hospital_claims_db
-- ============================================

-- Step 1: Create the database

CREATE DATABASE hospital_claims_db;

-- Step 2: Connect to it

-- -----------------------------------------------
-- TABLE 1: patients
-- Stores basic patient information
-- -----------------------------------------------
CREATE TABLE patients (
    patient_id      SERIAL PRIMARY KEY,
    name            VARCHAR(100) NOT NULL,
    age             INT,
    gender          VARCHAR(10),
    city            VARCHAR(50),
    phone           VARCHAR(15),
    insurance_type  VARCHAR(30)
);

-- -----------------------------------------------
-- TABLE 2: insurance_providers
-- Stores TPA and insurance company details
-- -----------------------------------------------
CREATE TABLE insurance_providers (
    provider_id          SERIAL PRIMARY KEY,
    provider_name        VARCHAR(100),
    provider_type        VARCHAR(30),
    avg_processing_days  INT
);

-- -----------------------------------------------
-- TABLE 3: admissions
-- Stores hospital admission details for each patient
-- -----------------------------------------------
CREATE TABLE admissions (
    admission_id      SERIAL PRIMARY KEY,
    patient_id        INT REFERENCES patients(patient_id),
    admission_date    DATE,
    department        VARCHAR(50),
    doctor_name       VARCHAR(100),
    diagnosis         VARCHAR(150),
    bed_type          VARCHAR(20),
    daily_bed_charge  NUMERIC(8,2),
    surgery_date      DATE,
    discharge_date    DATE 
);

-- -----------------------------------------------
-- TABLE 4: claims
-- CORE TABLE — stores insurance claim details
-- -----------------------------------------------
CREATE TABLE claims (
    claim_id            SERIAL PRIMARY KEY,
    admission_id        INT REFERENCES admissions(admission_id),
    provider_id         INT REFERENCES insurance_providers(provider_id),
    claimed_amount      NUMERIC(10,2),
    approved_amount     NUMERIC(10,2),
    patient_copay       NUMERIC(10,2),
    submission_date     DATE,
    approval_date       DATE,
    claim_status        VARCHAR(30),
    rejection_reason    VARCHAR(150),
    resubmission_count  INT DEFAULT 0,
    missing_document    VARCHAR(100)
);

-- -----------------------------------------------
-- TABLE 5: claim_timeline
-- Tracks every stage a claim goes through
-- -----------------------------------------------
CREATE TABLE claim_timeline (
    timeline_id   SERIAL PRIMARY KEY,
    claim_id      INT REFERENCES claims(claim_id),
    stage         VARCHAR(60),
    stage_date    DATE,
    days_in_stage INT,
    remarks       VARCHAR(200)
);

-- -----------------------------------------------
-- VERIFY: Check all tables were created
-- -----------------------------------------------
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;

-- You should see 5 rows:
-- admissions
-- claim_timeline
-- claims
-- insurance_providers
-- patients