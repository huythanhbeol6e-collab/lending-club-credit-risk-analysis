-- Q12: Tỷ lệ vỡ nợ theo năm và mức thay đổi so với năm trước (Bỏ 2018, gộp 2007-2009)
WITH yearly AS (
  SELECT CASE 
           WHEN YEAR(issue_date) <= 2009 THEN '2007-2009'
           ELSE CAST(YEAR(issue_date) AS VARCHAR(4))
         END AS nam,
         CASE WHEN YEAR(issue_date) <= 2009 THEN 2008 ELSE YEAR(issue_date) END AS nam_sort,
         AVG(CAST(is_default AS FLOAT)) AS ty_le_vo_no
  FROM loans_clean
  WHERE YEAR(issue_date) < 2018
  GROUP BY CASE 
             WHEN YEAR(issue_date) <= 2009 THEN '2007-2009'
             ELSE CAST(YEAR(issue_date) AS VARCHAR(4))
           END,
           CASE WHEN YEAR(issue_date) <= 2009 THEN 2008 ELSE YEAR(issue_date) END
)
SELECT nam,
       ty_le_vo_no,
       (ty_le_vo_no - LAG(ty_le_vo_no) OVER (ORDER BY nam_sort)) * 100 AS thay_doi_diem_pp
FROM yearly
ORDER BY nam_sort;