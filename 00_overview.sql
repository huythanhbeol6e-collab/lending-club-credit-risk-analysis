SELECT
  SUM(CASE WHEN dti IS NULL THEN 1 ELSE 0 END) AS thieu_dti,
  SUM(CASE WHEN dti < 0 OR dti > 100 THEN 1 ELSE 0 END) AS dti_bat_thuong,
  SUM(CASE WHEN annual_inc = 0 THEN 1 ELSE 0 END) AS annual_inc_bang_0,
  SUM(CASE WHEN emp_length IS NULL THEN 1 ELSE 0 END) AS thieu_emp_length
FROM loans_clean;
SELECT
  SUM(CASE WHEN dti IS NULL THEN 1 ELSE 0 END) AS dti_bi_null_sau_clean,
  SUM(CASE WHEN dti < 0 OR dti > 100 THEN 1 ELSE 0 END) AS dti_ngoai_khoang_con_lai, -- phải = 0
  SUM(CASE WHEN annual_inc = 0 THEN 1 ELSE 0 END) AS annual_inc_0_con_lai, -- phải = 0
  SUM(CASE WHEN emp_length IS NULL THEN 1 ELSE 0 END) AS emp_length_null_con_lai -- phải = 0
FROM loans_clean;