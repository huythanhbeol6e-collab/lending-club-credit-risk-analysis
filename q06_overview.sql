WITH base AS (
    SELECT *,
           CASE
               WHEN dti < 10 THEN '1. <10'
               WHEN dti < 20 THEN '2. 10-20'
               WHEN dti < 30 THEN '3. 20-30'
               ELSE '4. >=30'
           END AS nhom_dti
    FROM loans_clean
    WHERE dti IS NOT NULL
)
SELECT
    nhom_dti,
    grade,
    COUNT(*) AS so_khoan_vay,
    AVG(CAST(is_default AS FLOAT)) AS ty_le_vo_no
FROM base
GROUP BY nhom_dti, grade
ORDER BY nhom_dti, grade;