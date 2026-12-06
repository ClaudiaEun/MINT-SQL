# MINT-SQL
M.I.N.T. — Management of Internships, Networking, & Tracking

### M.I.N.T. is a relational database designed for CIS 458 (Organizational Databases) to unify university career management for students, recruiters, and academic advisors. Built to eliminate fragmented job boards, duplicate applications, and limited advisor visibility, the system centralizes job listings, application submissions, and interview tracking in one schema.  

# Key Highlights
1. Relational Schema: 6 core tables (Recruiter, Advisor, JobListing, Student, Application, and Interview) structured with 6 primary keys and 5 foreign keys.
2. Data Integrity & Constraints: Enforces entity, referential, and domain integrity through NOT NULL, PRIMARY KEY, FOREIGN KEY, and CHECK constraints (including a 0–4 GPA scale, non-negative hourly rates, and restricted status/format enums).
3. Analytical Queries & Views: Includes 16 SQL queries and 2 reporting views (Major_Application_Summary and Completed_Interview_Stats) to monitor application trends, compensation benchmarks, advisor workloads, and interview outcomes.Planned Scope: Modeled to support up to 15,000 students, 500 recruiters, 100 advisors, and 2,000 job listings.

# Tech Stack & Contributors
5.  Tools: SQL (DDL, DML, Views, Analytical Queries)
6.  Team: Claudia dela Paz, Naomi Knox, and Parul Sharma   
