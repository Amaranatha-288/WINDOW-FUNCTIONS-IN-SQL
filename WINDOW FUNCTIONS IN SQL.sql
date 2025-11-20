-- WINDOW FUCTIONS
-- 1)
SELECT
    *,
    SUM(unit_price) OVER(ORDER BY launch_date) AS SUM
FROM
    dim_product;
-- 2) FRAMES
SELECT
    *,
    SUM(unit_price) OVER(ORDER BY launch_date ROWS BETWEEN unbounded preceding AND current row) AS running_sum
FROM
 dim_product;