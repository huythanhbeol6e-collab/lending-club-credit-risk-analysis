SELECT
    CASE
        WHEN YEAR(issue_date) BETWEEN 2007 AND 2009
            THEN '2007-2009'
        ELSE CAST(YEAR(issue_date) AS VARCHAR(4))
    END AS nam_nhom,
    COUNT(*) AS so_khoan_vay,
    AVG(int_rate) AS lai_suat_tb,
    AVG(CAST(is_default AS FLOAT)) AS ty_le_vo_no
FROM loans_clean
WHERE YEAR(issue_date) < 2018
GROUP BY
    CASE
        WHEN YEAR(issue_date) BETWEEN 2007 AND 2009
            THEN '2007-2009'
        ELSE CAST(YEAR(issue_date) AS VARCHAR(4))
    END
ORDER BY nam_nhom;