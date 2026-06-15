-- =========================================
-- DATA CLEANING
-- =========================================
-- Before analysis, the dataset was reviewed for inconsistencies and cleaned to improve data quality.

-- Fix approval dates occurring before submission dates
-- Problem: approval_date < submission_date

-- Impact: Negative processing times were generated during KPI calculations.

-- Resolution: Updated approval dates to occur after submission dates.

UPDATE claims
SET approval_date = submission_date + 10
WHERE approval_date < submission_date;


-- Standardize approved amounts
-- Problem: Some approved claims contained unrealistic reimbursement values.

-- Impact: Approval percentage calculations produced misleading results.

-- Resolution: Standardized approved amounts based on claimed amounts

UPDATE claims
SET approved_amount =
CASE
    WHEN claimed_amount < 50000 THEN claimed_amount * 0.95
    WHEN claimed_amount < 100000 THEN claimed_amount * 0.90
    ELSE claimed_amount * 0.80
END
WHERE claim_status = 'Approved';

-- Standardize surgery dates
-- Problem: Some admission records contained surgery dates earlier than admission dates.

-- Impact: Surgery wait-time analysis produced negative values and inaccurate operational insights.

-- Resolution: Corrected invalid surgery dates by assigning a realistic surgery date between 0 and 14 days after admission.

UPDATE admissions
SET surgery_date = admission_date + FLOOR(RANDOM() * 15)::INT
WHERE surgery_date < admission_date;

-- Standardize surgery delays
-- Problem: 181 admission records contained surgery dates more than 90 days after admission, creating unrealistic waiting periods.

-- Impact: Surgery delay analysis produced inflated delay metrics and misleading operational insights.

-- Resolution: Standardized excessive surgery delays by assigning a realistic surgery date between 0 and 30 days after admission.

UPDATE admissions
SET surgery_date = admission_date + FLOOR(RANDOM() * 31)::INT
WHERE (surgery_date - admission_date) > 90;

-- Standardize claim approval delays
-- Problem: Some claims had approval delays exceeding one year due to synthetic data generation.

-- Impact: Revenue impact calculations and claim processing analysis produced unrealistic results.

-- Resolution: Restricted approval delays to a realistic range of 1–90 days after claim submission.

UPDATE CLAIMS
SET APPROVAL_DATE=SUBMISSION_DATE+FLOOR(RANDOM()*90+1)::INT
WHERE APPROVAL_DATE-SUBMISSION_DATE>90;