-- Q9: Tổn thất của các khoản Charged Off theo grade
-- Ghi chú: Trong bộ dữ liệu LendingClub, cột total_pymnt đã bao gồm cả recoveries.
-- Do đó tổn thất ròng của khoản vỡ nợ = loan_amnt - total_pymnt.
-- Lưu ý: Query bonus tính lợi nhuận ròng toàn bộ dữ liệu bị right-censoring
-- (các khoản vay 2015-2018 chưa đáo hạn hết), chỉ dùng để tham khảo;
-- kết quả tin cậy nên lấy từ q13 (cohort 2012-2013).
SELECT grade,
       COUNT(*) AS so_khoan_vo_no,
       SUM(loan_amnt) AS tong_tien_vay,
       SUM(total_pymnt) AS tong_da_thu,
       SUM(loan_amnt - total_pymnt) AS ton_that_rong
FROM loans_clean
WHERE is_default = 1
GROUP BY grade
ORDER BY ton_that_rong DESC;

-- Bonus: Lợi nhuận ròng theo grade (cả khoản trả xong lẫn vỡ nợ)
SELECT grade,
       AVG(int_rate) AS lai_suat_tb,
       AVG(CAST(is_default AS FLOAT)) AS ty_le_vo_no,
       (SUM(total_pymnt) - SUM(loan_amnt)) / SUM(loan_amnt) AS loi_nhuan_rong
FROM loans_clean
GROUP BY grade
ORDER BY grade;