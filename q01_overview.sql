-- Q2: Tổng quan danh mục: số khoản vay, tổng tiền vay, lãi suất TB, tỷ lệ vỡ nợ chung
SELECT COUNT(*) AS so_khoan_vay,
       SUM(loan_amnt) AS tong_tien_vay,
       AVG(int_rate) AS lai_suat_tb,
       AVG(CAST(is_default AS FLOAT)) AS ty_le_vo_no
FROM loans_clean;