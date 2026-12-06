# Sales Analytics Dashboard

Interactive Power BI analysis of a sample sales dataset covering six countries and 2025. The report explores sales, profit, discounts, payment methods, product categories, locations, and time patterns.

[View interactive dashboard](https://app.powerbi.com/view?r=eyJrIjoiZDk4NGIyZjctNTYzOC00ZjUzLThiODItNzM2ZDgwNjViMGRjIiwidCI6ImZmNTk4ODcwLWQ3MjEtNDkyOS1hZTBiLTliYWZiYzA0ZGYyZCIsImMiOjR9)

## Data and scope

The repository contains six country CSV files and 3,002 transaction records in total. This is a sample dataset, not live client or company data. The source files include two anomalous records with `Product_Name = "Again"` and `Category = "Again"`; treat category-level conclusions cautiously until those rows are investigated or excluded consistently in the report.

## Key metrics

Metrics below are calculated from the CSVs using:
- Gross line amount = `Price_per_Unit * Quantity_Purchased`
- Net sales = gross line amount minus `Discount_Applied`
- Profit = net sales minus `Cost_Price * Quantity_Purchased`

Gross line amount and net sales are different: the discount is subtracted when calculating net sales. Therefore, comparing `Total Amount` (used as net sales in the report) directly with price multiplied by quantity, without subtracting the discount, will not reconcile.

| Metric | Recalculated value |
|---|---:|
| Transactions | 3,002 |
| Net sales | $4,135,495.65 |
| Profit | $958,665.51 |
| Discounts | $76,692.13 |
| Average order value | $1,377.58 |

These figures are calculated from the repository CSVs. Confirm the Power BI measures use the same definitions before treating the report and README as reconciled.

## Dashboard preview

![Sales Dashboard](assets/dashboard-screenshot.png)

## Tools and workflow

- Excel / Power Query: data preparation and transformation
- Power BI: report visuals, filters, and KPI presentation
- DAX / data modeling: measures and relationships (see the PBIX file)

## Questions explored

- How do net sales and profit vary by country, category, payment method, and time?
- Which locations and categories contribute most to recorded profit?
- How do sales and discounts vary over the year and across weekdays?
- Which metrics are descriptive and which require additional evidence before making a business recommendation?

## Findings

- Home & Kitchen has the highest net sales among the listed categories in the source files ($732.54K); the two anomalous "Again" rows should be checked before finalizing category comparisons.
- Mobile Payment represents approximately 34.25% of net sales, followed by Credit Card (33.03%) and Cash (32.72%).
- December has the highest monthly net sales in the source data ($523.78K), followed by January ($441.49K) and July ($433.70K).
- Sunday has the highest net sales ($773.73K) and profit ($184.82K) by weekday in this sample. These are descriptive results and do not establish a cause or guarantee future demand.

## Limitations

The dataset is a sample and contains data-quality anomalies. Geographic or seasonal patterns should not be presented as evidence of market growth, future demand, or expansion opportunity without additional context. Validate all dashboard calculations against the definitions above.
