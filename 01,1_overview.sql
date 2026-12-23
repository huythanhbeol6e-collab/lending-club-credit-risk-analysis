SELECT CASE WHEN emp_length IS NULL THEN 'Unknown' ELSE 'Known' END AS nhom,
       COUNT(*) AS so_khoan_vay,
       AVG(CAST(is_default AS FLOAT)) AS ty_le_vo_no
FROM loans
GROUP BY CASE WHEN emp_length IS NULL THEN 'Unknown' ELSE 'Known' END;