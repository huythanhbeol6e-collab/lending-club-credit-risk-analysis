-- Q11: Trong từng purpose, xếp hạng các grade theo tỷ lệ vỡ nợ
WITH g AS (
  SELECT purpose, grade,
         COUNT(*)                       AS so_khoan_vay,
         AVG(CAST(is_default AS FLOAT)) AS ty_le_vo_no
  FROM loans_clean
  GROUP BY purpose, grade
)
SELECT purpose, grade, so_khoan_vay, ty_le_vo_no,
       RANK() OVER (PARTITION BY purpose ORDER BY ty_le_vo_no DESC) AS hang
FROM g
ORDER BY purpose, hang;