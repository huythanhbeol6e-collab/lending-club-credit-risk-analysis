-- Q13: Lợi nhuận ròng theo grade, chỉ cohort 2012-2013 (đã đáo hạn đủ cả 36 và 60 tháng)
SELECT grade,
       COUNT(*) AS so_khoan_vay,
       AVG(int_rate) AS lai_suat_tb,
       AVG(CAST(is_default AS FLOAT)) AS ty_le_vo_no,
       (SUM(total_pymnt) - SUM(loan_amnt)) / SUM(loan_amnt) AS loi_nhuan_rong
FROM loans_clean
WHERE YEAR(issue_date) BETWEEN 2012 AND 2013
GROUP BY grade
ORDER BY grade;