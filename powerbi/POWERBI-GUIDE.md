# Power BI setup guide

## Import the data

1. Open Power BI Desktop and choose **Get data > Text/CSV**.
2. Select `sales-data.csv` from this project folder and choose **Transform Data**.
3. In Power Query, set `OrderDate` to Date, `UnitsSold` to Whole Number, `UnitPrice` and `UnitCost` to Decimal Number, and `DiscountPct` to Decimal Number.
4. Choose **Close & Apply**. Rename the imported table to `Sales` if Power BI gave it another name.
5. Create these measures using **Modeling > New measure**:

~~~DAX
Revenue = SUMX(Sales, Sales[UnitsSold] * Sales[UnitPrice] * (1 - Sales[DiscountPct]))

Total Cost = SUMX(Sales, Sales[UnitsSold] * Sales[UnitCost])

Gross Profit = [Revenue] - [Total Cost]

Gross Margin % = DIVIDE([Gross Profit], [Revenue])

Orders = DISTINCTCOUNT(Sales[OrderID])

Units Sold = SUM(Sales[UnitsSold])

Average Order Revenue = DIVIDE([Revenue], [Orders])

Discounted Orders = CALCULATE([Orders], Sales[DiscountPct] > 0)
~~~

## Build the report page

- Add four Card visuals for Revenue, Gross Profit, Gross Margin %, and Orders.
- Add a Line chart with `OrderDate` on the X-axis and Revenue plus Gross Profit as values. Use the date hierarchy at Month level.
- Add a Clustered bar chart with Region as the Y-axis and Revenue as values. Sort descending by Revenue.
- Add a bar chart with Product on the Y-axis and Revenue as values.
- Add slicers for OrderDate, Region, and Category.
- Format Revenue and Gross Profit as Indian Rupees (₹) and Gross Margin % as a percentage.

## Questions to answer

- Which month has the highest revenue?
- Which region contributes the most revenue and profit?
- Which products have high revenue but lower gross margin?
- How do discounted orders compare with orders without a discount?

All included records are fictional practice data. Label the report accordingly if you share it.
