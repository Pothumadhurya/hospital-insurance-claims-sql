-- ============================================
-- FILE: 02_insert_data.sql
-- PURPOSE: Insert sample data into all 5 tables (for original data refer data/folder)
-- RUN THIS AFTER 01_create_tables.sql
-- ============================================

-- -----------------------------------------------
-- INSERT INTO patients (50 rows)
-- Run this first — admissions table depends on it
-- -----------------------------------------------
INSERT INTO patients (name, age, gender, city, phone, insurance_type) VALUES
('Ravi Kumar',        34, 'Male',   'Mumbai',    '9876543210', 'Corporate'),
('Priya Sharma',      28, 'Female', 'Delhi',     '9823456781', 'Individual'),
('Arjun Reddy',       45, 'Male',   'Hyderabad', '9712345678', 'Corporate'),
('Sneha Patil',       32, 'Female', 'Pune',      '9634567890', 'Govt Scheme'),
('Vikram Singh',      55, 'Male',   'Delhi',     '9556789012', 'Corporate'),
('Anita Desai',       40, 'Female', 'Ahmedabad', '9478901234', 'Individual'),
('Suresh Nair',       60, 'Male',   'Chennai',   '9390123456', 'Govt Scheme'),
('Kavitha Menon',     25, 'Female', 'Bangalore', '9212345678', 'Corporate'),
('Rahul Gupta',       38, 'Male',   'Kolkata',   '9134567890', 'None'),
('Deepa Joshi',       47, 'Female', 'Mumbai',    '9056789012', 'Corporate'),
('Manoj Tiwari',      52, 'Male',   'Lucknow',   '8978901234', 'Individual'),
('Sunita Rao',        36, 'Female', 'Hyderabad', '8890123456', 'Corporate'),
('Anil Sharma',       63, 'Male',   'Jaipur',    '8712345678', 'Govt Scheme'),
('Rekha Iyer',        29, 'Female', 'Chennai',   '8634567890', 'Individual'),
('Kiran Bhat',        41, 'Male',   'Bangalore', '8556789012', 'Corporate'),
('Pooja Verma',       33, 'Female', 'Delhi',     '8478901234', 'Corporate'),
('Sanjay Mehta',      57, 'Male',   'Ahmedabad', '8390123456', 'Individual'),
('Lakshmi Pillai',    44, 'Female', 'Kochi',     '8212345678', 'Govt Scheme'),
('Nitin Kulkarni',    31, 'Male',   'Pune',      '8134567890', 'Corporate'),
('Geeta Pandey',      50, 'Female', 'Varanasi',  '8056789012', 'None'),
('Ramesh Yadav',      48, 'Male',   'Patna',     '7978901234', 'Govt Scheme'),
('Divya Krishnan',    27, 'Female', 'Chennai',   '7890123456', 'Corporate'),
('Ajay Bhatt',        39, 'Male',   'Dehradun',  '7712345678', 'Individual'),
('Meena Saxena',      54, 'Female', 'Agra',      '7634567890', 'Corporate'),
('Prakash Dubey',     62, 'Male',   'Bhopal',    '7556789012', 'Govt Scheme'),
('Nisha Kapoor',      35, 'Female', 'Mumbai',    '7478901234', 'Corporate'),
('Sunil Jain',        43, 'Male',   'Surat',     '7390123456', 'Individual'),
('Pallavi Deshpande', 30, 'Female', 'Nagpur',    '7212345678', 'Corporate'),
('Rohit Mishra',      46, 'Male',   'Kanpur',    '7134567890', 'None'),
('Swati Agarwal',     26, 'Female', 'Delhi',     '7056789012', 'Corporate'),
('Vinod Chauhan',     58, 'Male',   'Shimla',    '6978901234', 'Individual'),
('Anjali Srivastava', 37, 'Female', 'Lucknow',   '6890123456', 'Corporate'),
('Ganesh Patel',      49, 'Male',   'Vadodara',  '6712345678', 'Govt Scheme'),
('Smita Naik',        42, 'Female', 'Goa',       '6634567890', 'Corporate'),
('Deepak Kaur',       56, 'Male',   'Amritsar',  '6556789012', 'Individual'),
('Asha Choudhary',    31, 'Female', 'Jodhpur',   '6478901234', 'Corporate'),
('Satish Bansal',     64, 'Male',   'Chandigarh','6390123456', 'Govt Scheme'),
('Usha Tiwari',       38, 'Female', 'Bhopal',    '6212345678', 'Individual'),
('Mohan Das',         53, 'Male',   'Kolkata',   '6134567890', 'Corporate'),
('Radha Pillai',      45, 'Female', 'Trivandrum','6056789012', 'Govt Scheme'),
('Hemant Shukla',     34, 'Male',   'Allahabad', '5978901234', 'Corporate'),
('Varsha Joshi',      28, 'Female', 'Nashik',    '5890123456', 'Individual'),
('Rajendra Patil',    61, 'Male',   'Kolhapur',  '5712345678', 'Govt Scheme'),
('Shilpa Hegde',      33, 'Female', 'Mangalore', '5634567890', 'Corporate'),
('Subramaniam R',     47, 'Male',   'Coimbatore','5556789012', 'Individual'),
('Kavita Mishra',     29, 'Female', 'Raipur',    '5478901234', 'Corporate'),
('Naresh Goyal',      55, 'Male',   'Ludhiana',  '5390123456', 'Corporate'),
('Bharti Mahajan',    40, 'Female', 'Jalandhar', '5212345678', 'Govt Scheme'),
('Alok Sinha',        36, 'Male',   'Ranchi',    '5134567890', 'Individual'),
('Preeti Bajaj',      24, 'Female', 'Noida',     '5056789012', 'Corporate');

-- -----------------------------------------------
-- INSERT INTO insurance_providers (6 rows)
-- Run this second — claims table depends on it
-- -----------------------------------------------
INSERT INTO insurance_providers (provider_name, provider_type, avg_processing_days) VALUES
('Star Health Insurance', 'Corporate TPA', 5),
('HDFC Ergo',             'Corporate TPA', 4),
('New India Assurance',   'Govt Scheme',   10),
('Medi Assist TPA',       'Corporate TPA', 6),
('Ayushman Bharat',       'Govt Scheme',   12),
('ICICI Lombard',         'Private',       4);

-- -----------------------------------------------
-- INSERT INTO admissions (50 rows)
-- Run this third — claims table depends on it
-- -----------------------------------------------
INSERT INTO admissions (patient_id, admission_date, department, doctor_name, diagnosis, bed_type, daily_bed_charge, surgery_date, discharge_date) VALUES
(1,  '2023-01-05', 'ENT',             'Dr. Suresh Menon',  'Chronic Sinusitis',       'Private',      4500, '2023-01-08', '2023-01-12'),
(2,  '2023-01-10', 'Cardiology',      'Dr. Anil Kapoor',   'Coronary Artery Disease', 'ICU',          8000, '2023-01-13', '2023-01-20'),
(3,  '2023-01-15', 'Orthopedics',     'Dr. Priya Nair',    'Knee Replacement',        'Semi-Private', 3000, '2023-01-18', '2023-01-25'),
(4,  '2023-01-20', 'General Surgery', 'Dr. Ramesh Iyer',   'Appendectomy',            'General',      1800, '2023-01-21', '2023-01-24'),
(5,  '2023-02-01', 'Neurology',       'Dr. Kavitha Rao',   'Brain Tumor Resection',   'ICU',          8000, '2023-02-05', '2023-02-15'),
(6,  '2023-02-08', 'Gynecology',      'Dr. Sunita Sharma', 'Fibroid Removal',         'Private',      4500, '2023-02-10', '2023-02-14'),
(7,  '2023-02-14', 'Cardiology',      'Dr. Anil Kapoor',   'Angioplasty',             'ICU',          8000, '2023-02-17', '2023-02-22'),
(8,  '2023-02-20', 'ENT',             'Dr. Suresh Menon',  'Tonsillectomy',           'General',      1800, '2023-02-21', '2023-02-23'),
(9,  '2023-03-01', 'Orthopedics',     'Dr. Priya Nair',    'Hip Replacement',         'Private',      4500, '2023-03-05', '2023-03-12'),
(10, '2023-03-10', 'General Surgery', 'Dr. Ramesh Iyer',   'Gallbladder Removal',     'Semi-Private', 3000, '2023-03-11', '2023-03-15'),
(11, '2023-03-15', 'ENT',             'Dr. Suresh Menon',  'Chronic Sinusitis',       'Semi-Private', 3000, '2023-03-19', '2023-03-23'),
(12, '2023-03-22', 'Cardiology',      'Dr. Meena Pillai',  'Heart Valve Repair',      'ICU',          8000, '2023-03-26', '2023-04-02'),
(13, '2023-04-01', 'Neurology',       'Dr. Kavitha Rao',   'Epilepsy Surgery',        'Private',      4500, '2023-04-05', '2023-04-10'),
(14, '2023-04-08', 'Orthopedics',     'Dr. Priya Nair',    'Spinal Disc Surgery',     'Private',      4500, '2023-04-12', '2023-04-18'),
(15, '2023-04-15', 'General Surgery', 'Dr. Ramesh Iyer',   'Hernia Repair',           'General',      1800, '2023-04-16', '2023-04-19'),
(16, '2023-04-20', 'Gynecology',      'Dr. Sunita Sharma', 'Hysterectomy',            'Semi-Private', 3000, '2023-04-23', '2023-04-28'),
(17, '2023-05-02', 'Cardiology',      'Dr. Anil Kapoor',   'Bypass Surgery',          'ICU',          8000, '2023-05-06', '2023-05-15'),
(18, '2023-05-10', 'ENT',             'Dr. Suresh Menon',  'Nasal Polyp Removal',     'General',      1800, '2023-05-11', '2023-05-13'),
(19, '2023-05-18', 'Orthopedics',     'Dr. Vikram Bose',   'ACL Reconstruction',      'Semi-Private', 3000, '2023-05-22', '2023-05-27'),
(20, '2023-05-25', 'General Surgery', 'Dr. Ramesh Iyer',   'Thyroid Surgery',         'Private',      4500, '2023-05-27', '2023-05-31'),
(21, '2023-06-01', 'Neurology',       'Dr. Kavitha Rao',   'Parkinson Treatment',     'Private',      4500, '2023-06-05', '2023-06-12'),
(22, '2023-06-08', 'Cardiology',      'Dr. Meena Pillai',  'Pacemaker Implant',       'ICU',          8000, '2023-06-11', '2023-06-16'),
(23, '2023-06-15', 'ENT',             'Dr. Suresh Menon',  'Deviated Nasal Septum',   'General',      1800, '2023-06-16', '2023-06-19'),
(24, '2023-06-22', 'Gynecology',      'Dr. Sunita Sharma', 'Ovarian Cyst Removal',    'Semi-Private', 3000, '2023-06-24', '2023-06-28'),
(25, '2023-07-03', 'General Surgery', 'Dr. Ramesh Iyer',   'Kidney Stone Surgery',    'Private',      4500, '2023-07-05', '2023-07-09'),
(26, '2023-07-10', 'Orthopedics',     'Dr. Priya Nair',    'Shoulder Replacement',    'Semi-Private', 3000, '2023-07-14', '2023-07-20'),
(27, '2023-07-18', 'Cardiology',      'Dr. Anil Kapoor',   'Coronary Artery Disease', 'ICU',          8000, '2023-07-22', '2023-07-29'),
(28, '2023-07-25', 'ENT',             'Dr. Suresh Menon',  'Chronic Sinusitis',       'Private',      4500, '2023-07-29', '2023-08-02'),
(29, '2023-08-01', 'Neurology',       'Dr. Kavitha Rao',   'Stroke Surgery',          'ICU',          8000, '2023-08-04', '2023-08-12'),
(30, '2023-08-10', 'General Surgery', 'Dr. Ramesh Iyer',   'Appendectomy',            'General',      1800, '2023-08-11', '2023-08-14'),
(31, '2023-08-18', 'Gynecology',      'Dr. Sunita Sharma', 'C-Section',               'Private',      4500, '2023-08-19', '2023-08-23'),
(32, '2023-08-25', 'Cardiology',      'Dr. Meena Pillai',  'Angioplasty',             'ICU',          8000, '2023-08-29', '2023-09-04'),
(33, '2023-09-04', 'Orthopedics',     'Dr. Vikram Bose',   'Knee Replacement',        'Semi-Private', 3000, '2023-09-08', '2023-09-15'),
(34, '2023-09-12', 'ENT',             'Dr. Suresh Menon',  'Tonsillectomy',           'General',      1800, '2023-09-13', '2023-09-15'),
(35, '2023-09-20', 'General Surgery', 'Dr. Ramesh Iyer',   'Gallbladder Removal',     'Semi-Private', 3000, '2023-09-21', '2023-09-25'),
(36, '2023-09-28', 'Neurology',       'Dr. Kavitha Rao',   'Brain Tumor Resection',   'ICU',          8000, '2023-10-02', '2023-10-10'),
(37, '2023-10-05', 'Cardiology',      'Dr. Anil Kapoor',   'Heart Valve Repair',      'ICU',          8000, '2023-10-09', '2023-10-16'),
(38, '2023-10-14', 'Gynecology',      'Dr. Sunita Sharma', 'Fibroid Removal',         'Private',      4500, '2023-10-17', '2023-10-21'),
(39, '2023-10-22', 'Orthopedics',     'Dr. Priya Nair',    'Hip Replacement',         'Semi-Private', 3000, '2023-10-26', '2023-11-02'),
(40, '2023-10-30', 'ENT',             'Dr. Suresh Menon',  'Nasal Polyp Removal',     'General',      1800, '2023-10-31', '2023-11-03'),
(41, '2023-11-06', 'General Surgery', 'Dr. Ramesh Iyer',   'Hernia Repair',           'General',      1800, '2023-11-07', '2023-11-10'),
(42, '2023-11-14', 'Cardiology',      'Dr. Meena Pillai',  'Bypass Surgery',          'ICU',          8000, '2023-11-18', '2023-11-26'),
(43, '2023-11-22', 'ENT',             'Dr. Suresh Menon',  'Deviated Nasal Septum',   'Private',      4500, '2023-11-26', '2023-11-29'),
(44, '2023-12-01', 'Neurology',       'Dr. Kavitha Rao',   'Epilepsy Surgery',        'Private',      4500, '2023-12-05', '2023-12-11'),
(45, '2023-12-08', 'Orthopedics',     'Dr. Vikram Bose',   'Spinal Disc Surgery',     'Semi-Private', 3000, '2023-12-12', '2023-12-18'),
(46, '2023-12-15', 'General Surgery', 'Dr. Ramesh Iyer',   'Thyroid Surgery',         'Private',      4500, '2023-12-17', '2023-12-21'),
(47, '2023-12-22', 'Gynecology',      'Dr. Sunita Sharma', 'Hysterectomy',            'Semi-Private', 3000, '2023-12-25', '2023-12-30'),
(48, '2024-01-08', 'Cardiology',      'Dr. Anil Kapoor',   'Pacemaker Implant',       'ICU',          8000, '2024-01-12', '2024-01-18'),
(49, '2024-01-15', 'ENT',             'Dr. Suresh Menon',  'Chronic Sinusitis',       'Private',      4500, '2024-01-20', '2024-01-24'),
(50, '2024-01-22', 'Orthopedics',     'Dr. Priya Nair',    'ACL Reconstruction',      'Semi-Private', 3000, '2024-01-26', '2024-02-01');

-- -----------------------------------------------
-- INSERT INTO claims (50 rows)
-- Run this fourth
-- -----------------------------------------------
INSERT INTO claims (admission_id, provider_id, claimed_amount, approved_amount, patient_copay, submission_date, approval_date, claim_status, rejection_reason, resubmission_count, missing_document) VALUES
(1,  1, 95000,  85500,  9500,  '2023-01-05', '2023-01-10', 'Approved',     NULL,                           0, NULL),
(2,  2, 280000, 252000, 28000, '2023-01-10', '2023-01-16', 'Approved',     NULL,                           0, NULL),
(3,  3, 175000, NULL,   NULL,  '2023-01-15', NULL,         'Rejected',     'Policy Lapsed',                0, 'Insurance Certificate'),
(4,  4, 45000,  40500,  4500,  '2023-01-20', '2023-01-25', 'Approved',     NULL,                           0, NULL),
(5,  1, 320000, 288000, 32000, '2023-02-01', '2023-02-09', 'Approved',     NULL,                           1, NULL),
(6,  5, 85000,  NULL,   NULL,  '2023-02-08', NULL,         'Pending',      NULL,                           0, NULL),
(7,  2, 260000, 234000, 26000, '2023-02-14', '2023-02-20', 'Approved',     NULL,                           0, NULL),
(8,  6, 38000,  34200,  3800,  '2023-02-20', '2023-02-24', 'Approved',     NULL,                           0, NULL),
(9,  3, 195000, NULL,   NULL,  '2023-03-01', NULL,         'Rejected',     'Missing Discharge Summary',    1, 'Discharge Summary'),
(10, 4, 72000,  64800,  7200,  '2023-03-10', '2023-03-16', 'Approved',     NULL,                           0, NULL),
(11, 1, 88000,  NULL,   NULL,  '2023-03-15', NULL,         'Resubmitted',  'Missing Doctor Certificate',   1, 'Doctor Certificate'),
(12, 2, 310000, 279000, 31000, '2023-03-22', '2023-04-01', 'Approved',     NULL,                           2, NULL),
(13, 5, 145000, 116000, 29000, '2023-04-01', '2023-04-10', 'Approved',     NULL,                           0, NULL),
(14, 6, 210000, 189000, 21000, '2023-04-08', '2023-04-16', 'Approved',     NULL,                           1, NULL),
(15, 1, 52000,  46800,  5200,  '2023-04-15', '2023-04-20', 'Approved',     NULL,                           0, NULL),
(16, 3, 115000, NULL,   NULL,  '2023-04-20', NULL,         'Rejected',     'Wrong Diagnosis Code',         0, 'Investigation Reports'),
(17, 4, 380000, 342000, 38000, '2023-05-02', '2023-05-12', 'Approved',     NULL,                           1, NULL),
(18, 2, 42000,  37800,  4200,  '2023-05-10', '2023-05-14', 'Approved',     NULL,                           0, NULL),
(19, 1, 128000, 115200, 12800, '2023-05-18', '2023-05-25', 'Approved',     NULL,                           0, NULL),
(20, 6, 95000,  85500,  9500,  '2023-05-25', '2023-05-30', 'Approved',     NULL,                           0, NULL),
(21, 5, 165000, NULL,   NULL,  '2023-06-01', NULL,         'Pending',      NULL,                           0, NULL),
(22, 2, 290000, 261000, 29000, '2023-06-08', '2023-06-15', 'Approved',     NULL,                           1, NULL),
(23, 4, 55000,  49500,  5500,  '2023-06-15', '2023-06-20', 'Approved',     NULL,                           0, NULL),
(24, 1, 78000,  70200,  7800,  '2023-06-22', '2023-06-28', 'Approved',     NULL,                           0, NULL),
(25, 3, 110000, NULL,   NULL,  '2023-07-03', NULL,         'Rejected',     'Incomplete Pre-auth Form',     1, 'Pre-auth Form'),
(26, 6, 148000, 133200, 14800, '2023-07-10', '2023-07-17', 'Approved',     NULL,                           0, NULL),
(27, 1, 295000, 265500, 29500, '2023-07-18', '2023-07-26', 'Approved',     NULL,                           2, NULL),
(28, 4, 105000, 94500,  10500, '2023-07-25', '2023-08-01', 'Approved',     NULL,                           1, NULL),
(29, 5, 340000, 272000, 68000, '2023-08-01', '2023-08-12', 'Approved',     NULL,                           0, NULL),
(30, 2, 48000,  43200,  4800,  '2023-08-10', '2023-08-14', 'Approved',     NULL,                           0, NULL),
(31, 6, 92000,  82800,  9200,  '2023-08-18', '2023-08-23', 'Approved',     NULL,                           0, NULL),
(32, 3, 275000, NULL,   NULL,  '2023-08-25', NULL,         'Resubmitted',  'Missing Discharge Summary',    2, 'Discharge Summary'),
(33, 1, 185000, 166500, 18500, '2023-09-04', '2023-09-13', 'Approved',     NULL,                           1, NULL),
(34, 4, 40000,  36000,  4000,  '2023-09-12', '2023-09-16', 'Approved',     NULL,                           0, NULL),
(35, 2, 76000,  68400,  7600,  '2023-09-20', '2023-09-26', 'Approved',     NULL,                           0, NULL),
(36, 5, 355000, 284000, 71000, '2023-09-28', '2023-10-10', 'Approved',     NULL,                           1, NULL),
(37, 6, 298000, 268200, 29800, '2023-10-05', '2023-10-14', 'Approved',     NULL,                           0, NULL),
(38, 1, 98000,  88200,  9800,  '2023-10-14', '2023-10-20', 'Approved',     NULL,                           0, NULL),
(39, 3, 198000, NULL,   NULL,  '2023-10-22', NULL,         'Rejected',     'Pre-existing Condition',       0, 'Medical History Documents'),
(40, 4, 44000,  39600,  4400,  '2023-10-30', '2023-11-04', 'Approved',     NULL,                           0, NULL),
(41, 2, 50000,  45000,  5000,  '2023-11-06', '2023-11-11', 'Approved',     NULL,                           0, NULL),
(42, 1, 365000, 328500, 36500, '2023-11-14', '2023-11-24', 'Approved',     NULL,                           2, NULL),
(43, 6, 108000, NULL,   NULL,  '2023-11-22', NULL,         'Pending',      NULL,                           0, NULL),
(44, 5, 158000, 126400, 31600, '2023-12-01', '2023-12-12', 'Approved',     NULL,                           1, NULL),
(45, 3, 215000, NULL,   NULL,  '2023-12-08', NULL,         'Rejected',     'Wrong Diagnosis Code',         1, 'Doctor Certificate'),
(46, 4, 98000,  88200,  9800,  '2023-12-15', '2023-12-20', 'Approved',     NULL,                           0, NULL),
(47, 2, 125000, 112500, 12500, '2023-12-22', '2023-12-29', 'Approved',     NULL,                           0, NULL),
(48, 1, 305000, 274500, 30500, '2024-01-08', '2024-01-16', 'Approved',     NULL,                           1, NULL),
(49, 6, 102000, 91800,  10200, '2024-01-15', '2024-01-23', 'Approved',     NULL,                           1, NULL),
(50, 4, 132000, 118800, 13200, '2024-01-22', '2024-01-29', 'Approved',     NULL,                           0, NULL);

-- -----------------------------------------------
-- INSERT INTO claim_timeline (stages for 20 claims)
-- Run this last — depends on claims table
-- -----------------------------------------------
INSERT INTO claim_timeline (claim_id, stage, stage_date, days_in_stage, remarks) VALUES
(1,'Submitted','2023-09-20',1,'Claim submitted'),
(1,'Under Review','2023-09-21',3,'TPA review'),
(1,'Approved','2023-09-24',0,'Approved'),
(2,'Submitted','2023-05-22',1,'Claim submitted'),
(2,'Deficiency Raised','2023-05-23',5,'Missing discharge summary'),
(2,'Resubmitted','2023-05-28',2,'Document uploaded'),
(2,'Approved','2023-05-30',0,'Approved'),
(3,'Submitted','2023-01-23',2,'Claim submitted'),
(3,'Rejected','2023-01-25',0,'Policy lapsed'),
(4,'Submitted','2023-01-08',1,'Claim submitted'),
(4,'Under Review','2023-01-09',4,'Medical review'),
(4,'Approved','2023-01-13',0,'Approved'),
(5,'Submitted','2024-04-19',1,'Claim submitted'),
(5,'Deficiency Raised','2024-04-20',4,'Missing certificate'),
(5,'Rejected','2024-04-24',0,'Not resolved'),
(6,'Submitted','2023-07-23',1,'Claim submitted'),
(6,'Under Review','2023-07-24',2,'Review'),
(6,'Approved','2023-07-26',0,'Approved'),
(7,'Submitted','2023-04-27',1,'Claim submitted'),
(7,'Deficiency Raised','2023-04-28',7,'Incomplete form'),
(7,'Resubmitted','2023-05-05',2,'Updated form'),
(7,'Approved','2023-05-07',0,'Approved'),
(8,'Submitted','2024-06-05',1,'Claim submitted'),
(8,'Approved','2024-06-06',0,'Fast track'),
(9,'Submitted','2023-07-12',2,'Claim submitted'),
(9,'Rejected','2023-07-14',0,'Duplicate claim'),
(10,'Submitted','2023-12-15',1,'Claim submitted'),
(10,'Under Review','2023-12-16',3,'Medical review'),
(10,'Approved','2023-12-19',0,'Approved');

-- -----------------------------------------------
-- VERIFY everything was inserted correctly
-- -----------------------------------------------
SELECT 'patients'            AS table_name, COUNT(*) AS row_count FROM patients
UNION ALL
SELECT 'insurance_providers' AS table_name, COUNT(*) AS row_count FROM insurance_providers
UNION ALL
SELECT 'admissions'          AS table_name, COUNT(*) AS row_count FROM admissions
UNION ALL
SELECT 'claims'              AS table_name, COUNT(*) AS row_count FROM claims
UNION ALL
SELECT 'claim_timeline'      AS table_name, COUNT(*) AS row_count FROM claim_timeline;

-- Expected output:
-- patients            | 200
-- insurance_providers | 6
-- admissions          | 500
-- claims              | 500
-- claim_timeline      | 29