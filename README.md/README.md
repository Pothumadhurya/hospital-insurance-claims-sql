# Hospital Insurance Claims Pipeline Analysis
A SQL project analyzing insurance claim rejections, approval delays, and revenue impact in hospitals — inspired by a real experience where a missing document delayed treatment by 2 days.


## Tools
PostgreSQL 17 · pgAdmin 4 · Mockaroo · GitHub


## Dataset
| Table               | Records |
|---------------------|---------|
| Patients            |   200   |
| Admissions          |   500   |
| Claims              |   500   |
| Insurance Providers |   6     |
| Claim Timeline      |   29    |


## SQL Concepts Used
SELECT · WHERE · GROUP BY · ORDER BY · JOIN · CASE WHEN · Subqueries · Aggregate Functions · Date Arithmetic · TO_CHAR() · UNION ALL


## Key Findings

**Claim Status**
| Status      | Count  |   %   |
|-------------|--------|-------|
| Pending     |  131   | 26.2% |
| Rejected    |  130   | 26.0% |
| Resubmitted |  121   | 24.2% |
| Approved    |  118   | 23.6% |

**Financials**
| Metric           |    Amount    |
|------------------|--------------|
| Total Claimed    | ₹2,07,02,228 |
| Total Approved   | ₹1,67,52,048 |
| Revenue Gap      |  ₹39,50,180  |
| Stuck in Pending | ₹2,22,24,599 |

**Top Rejection Reasons**
1. Missing Pre-Authorization — 43 cases
2. Wrong Diagnosis Code — 39 cases
3. Policy Lapsed — 39 cases
4. Incomplete Form — 35 cases
5. Duplicate Claim — 34 cases


**Highest Rejection Rate by Department**
Neurology 38.46% → Orthopedics 27.17% → ENT 27.16%

**Slowest TPA Approval (Avg Days)**
Medi Assist 39 days → Star Health 38 days → HDFC Ergo 29 days

**243 claims** required more than one submission — nearly half of all claims.

Claim delays caused up to **89 days surgery wait** and generated up to **₹6,91,041 extra room revenue** per patient — a dual financial impact.


## How to Run
1. Install PostgreSQL + pgAdmin
2. Create database `hospital_claims_db`
3. Run `01_create_tables.sql` → `02_insert_data.sql`
4. Run `03_basic_analysis.sql` and `04_intermediate_analysis.sql`


