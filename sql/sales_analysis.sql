-- Sales Analytics Dashboard - PostgreSQL Preparation & Analysis Queries
-- Dataset: 3,002 retail transactions across 6 country CSV files (Jan-Dec 2025)

-- 1. Combine all 6 country staging tables
CREATE TABLE IF NOT EXISTS public."Sales Data" AS
SELECT * FROM public."Sales Canada"
UNION ALL
SELECT * FROM public."Sales China"
UNION ALL
SELECT * FROM public."Sales India"
UNION ALL
SELECT * FROM public."Sales Nigeria"
UNION ALL
SELECT * FROM public."Sales UK"
UNION ALL
SELECT * FROM public."Sales US";

-- 2. Audit missing values in key numeric and categorical fields
SELECT *
FROM public."Sales Data"
WHERE "Country" IS NULL
   OR "Price Per Unit" IS NULL
   OR "Quantity Purchased" IS NULL
   OR "Cost Price" IS NULL
   OR "Discount Applied" IS NULL;

-- 3. Audit duplicate transaction IDs
SELECT
    "Transaction ID",
    COUNT(*) AS row_count
FROM public."Sales Data"
GROUP BY "Transaction ID"
HAVING COUNT(*) > 1;

-- 4. Impute the two incomplete numeric source records documented during audit
UPDATE public."Sales Data"
SET "Quantity Purchased" = 3
WHERE "Transaction ID" = '00a30472-89a0-4688-9d33-67ea8ccf7aea'
  AND "Quantity Purchased" IS NULL;

UPDATE public."Sales Data"
SET "Price Per Unit" = (
    SELECT AVG("Price Per Unit")
    FROM public."Sales Data"
    WHERE "Price Per Unit" IS NOT NULL
)
WHERE "Transaction ID" = '001898f7-b696-4356-91dc-8f2b73d09c63'
  AND "Price Per Unit" IS NULL;

-- 5. Add derived net sales and transaction profit columns
ALTER TABLE public."Sales Data"
ADD COLUMN IF NOT EXISTS "Total Amount" NUMERIC(10, 2);

UPDATE public."Sales Data"
SET "Total Amount" = ("Price Per Unit" * "Quantity Purchased") - "Discount Applied";

ALTER TABLE public."Sales Data"
ADD COLUMN IF NOT EXISTS "Profit" NUMERIC(10, 2);

UPDATE public."Sales Data"
SET "Profit" = "Total Amount" - ("Cost Price" * "Quantity Purchased");

-- 6. Sales revenue and profit by country (sample date window)
SELECT
    "Country",
    SUM("Total Amount") AS "Total Revenue",
    SUM("Profit") AS "Total Profit"
FROM public."Sales Data"
WHERE "Date" BETWEEN '2025-02-10' AND '2025-02-14'
GROUP BY "Country"
ORDER BY "Total Revenue" DESC;

-- 7. Top 5 best-selling products by units sold
SELECT
    "Product Name",
    SUM("Quantity Purchased") AS "Total Units Sold"
FROM public."Sales Data"
WHERE "Date" BETWEEN '2025-02-10' AND '2025-02-14'
GROUP BY "Product Name"
ORDER BY "Total Units Sold" DESC
LIMIT 5;

-- 8. Top 5 sales representatives by net sales
SELECT
    "Sales Representative",
    SUM("Total Amount") AS "Total Sales"
FROM public."Sales Data"
WHERE "Date" BETWEEN '2025-02-10' AND '2025-02-14'
GROUP BY "Sales Representative"
ORDER BY "Total Sales" DESC
LIMIT 5;

-- 9. Top 5 store locations by net sales
SELECT
    "Store Location",
    SUM("Total Amount") AS "Total Sales",
    SUM("Profit") AS "Total Profit"
FROM public."Sales Data"
WHERE "Date" BETWEEN '2025-02-10' AND '2025-02-14'
GROUP BY "Store Location"
ORDER BY "Total Sales" DESC
LIMIT 5;

-- 10. Summary statistics across the selected period
SELECT
    MIN("Total Amount") AS "Min Sales Value",
    MAX("Total Amount") AS "Max Sales Value",
    AVG("Total Amount") AS "Avg Sales Value",
    SUM("Total Amount") AS "Total Sales Value",
    MIN("Profit") AS "Min Profit",
    MAX("Profit") AS "Max Profit",
    AVG("Profit") AS "Avg Profit",
    SUM("Profit") AS "Total Profit"
FROM public."Sales Data"
WHERE "Date" BETWEEN '2025-02-10' AND '2025-02-14';
