SELECT term_months,
       COUNT(*)                       AS so_khoan_vay,
       AVG(CAST(is_default AS FLOAT)) AS ty_le_vo_no
FROM loans_clean
GROUP BY term_months
ORDER BY ty_le_vo_no DESC;