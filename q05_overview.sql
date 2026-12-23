-- Q5: Tỷ lệ vỡ nợ theo nhóm thu nhập (loại annual_inc = 0 qua view)
WITH base AS (
  SELECT *,
         CASE WHEN annual_inc < 30000  THEN '1. <30k'
              WHEN annual_inc < 60000  THEN '2. 30-60k'
              WHEN annual_inc < 100000 THEN '3. 60-100k'
              ELSE                          '4. >100k'
         END AS nhom_thu_nhap
  FROM loans_clean
  WHERE annual_inc IS NOT NULL
)
SELECT nhom_thu_nhap,
       COUNT(*) AS so_khoan_vay,
       AVG(CAST(is_default AS FLOAT)) AS ty_le_vo_no
FROM base
GROUP BY nhom_thu_nhap
ORDER BY nhom_thu_nhap;