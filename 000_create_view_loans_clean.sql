/*
Data cleaning rules:
- annual_inc = 0 -> NULL hoặc xử lý để tránh chia cho 0
- dti bất thường -> NULL
- emp_length thiếu -> 'Unknown'
*/
CREATE OR ALTER VIEW loans_clean AS   
SELECT loan_amnt, int_rate, grade, sub_grade,  
       ISNULL(emp_length, 'Unknown') AS emp_length,  
       home_ownership,  
       CASE WHEN annual_inc > 0 THEN annual_inc END AS annual_inc,  
       verification_status, loan_status, purpose, addr_state,  
       CASE WHEN dti BETWEEN 0 AND 100 THEN dti END AS dti,  
       total_pymnt, recoveries, is_default, term_months, issue_date  
FROM loans;