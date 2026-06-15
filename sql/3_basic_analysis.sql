-- ============================================
-- FILE: 03_basic_analysis.sql
-- CONCEPTS: SELECT, GROUP BY, JOIN, COUNT, SUM, WHERE, ORDER BY, LIMIT
-- ============================================

-- Q1. How many total claims were submitted?
SELECT COUNT(*) AS total_claim FROM claims;

-- Q2. How many claims are Approved vs Rejected vs Pending vs Resubmitted?
SELECT claim_status, COUNT(*) AS total_claims,
        ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM claims), 2) AS percentage FROM claims
        GROUP BY claim_status ORDER BY total_claims DESC;

-- Q3. Total money claimed vs total money approved vs revenue gap
SELECT SUM(claimed_amount) AS total_claimed, SUM(approved_amount) AS total_approved,
        SUM(claimed_amount - approved_amount) AS total_revenue_gap FROM claims WHERE claim_status = 'Approved';

-- Q4. Which insurance provider rejects the most claims?
SELECT ip.provider_name, COUNT(*) AS total_rejections FROM claims c JOIN insurance_providers ip 
       ON c.provider_id = ip.provider_id WHERE c.claim_status = 'Rejected' 
       GROUP BY ip.provider_name ORDER BY total_rejections DESC;

-- Q5. What are the top 5 reasons claims get rejected?
SELECT rejection_reason, COUNT(*) AS total_cases FROM claims WHERE claim_status IN ('Rejected', 'Resubmitted')
        AND rejection_reason IS NOT NULL GROUP BY rejection_reason ORDER BY total_cases DESC LIMIT 5;

-- Q6. Which documents are most commonly missing?
SELECT missing_document, COUNT(*) AS frequency FROM claims WHERE missing_document IS NOT NULL
        GROUP BY missing_document ORDER BY frequency DESC;

-- Q7. How much money is stuck in pending claims right now?
SELECT COUNT(*) AS pending_claims, SUM(claimed_amount) AS total_money_stuck
        FROM claims WHERE claim_status = 'Pending';
