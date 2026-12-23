-- Q14: Lợi nhuận ròng theo grade và kỳ hạn, cohort 2012-2013
SELECT grade, term_months,
       COUNT(*) AS so_khoan_vay,
       AVG(CAST(is_default AS FLOAT)) AS ty_le_vo_no,
       (SUM(total_pymnt) - SUM(loan_amnt)) / SUM(loan_amnt) AS loi_nhuan_rong
FROM loans_clean
WHERE YEAR(issue_date) BETWEEN 2012 AND 2013
GROUP BY grade, term_months
ORDER BY grade, term_months;