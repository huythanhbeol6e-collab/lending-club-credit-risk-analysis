SELECT purpose,
       COUNT(*)                       AS so_khoan_vay,
       AVG(CAST(is_default AS FLOAT)) AS ty_le_vo_no
FROM loans_clean
GROUP BY purpose
HAVING COUNT(*) >= 1000
ORDER BY ty_le_vo_no DESC;