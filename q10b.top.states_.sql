-- Q10: Top 5 bang có tỷ lệ vỡ nợ cao nhất (bang có từ 5.000 khoản vay trở lên)
WITH state_stat AS (
  SELECT addr_state,
         COUNT(*) AS so_khoan_vay,
         AVG(CAST(is_default AS FLOAT)) AS ty_le_vo_no
  FROM loans_clean
  GROUP BY addr_state
  HAVING COUNT(*) >= 5000
)
SELECT TOP 5 addr_state, so_khoan_vay, ty_le_vo_no
FROM state_stat
ORDER BY ty_le_vo_no DESC;