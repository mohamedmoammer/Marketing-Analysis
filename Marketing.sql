/* ============================================================================
   Marketing Analysis - analysis script
   ----------------------------------------------------------------------------
   Database : Marketing            (Microsoft SQL Server, T-SQL dialect)
   Tables   : products, customers, geography, customer_reviews,
              engagement_data, customer_journey
   Row counts, from the dashboard (year slicer = 2023):
                products ......... 20
                customer_reviews . 440
                customers, geography, engagement_data, customer_journey
                                 : not recorded in this repo
   Notes    : T-SQL specific functions used here are CHARINDEX, LEN, LEFT and
              RIGHT (plus USE for the database context). Everything else is
              standard SQL. The script runs top to bottom, one statement per
              step, each one terminated.
              Raw SELECT * profiling dumps are in explore.sql.
   ============================================================================ */

USE Marketing;

-- ---------------------------------------------------------------------------
-- 1. Products: bucket each product into a price band
-- ---------------------------------------------------------------------------
SELECT *,
    CASE
        WHEN Price < 50 THEN 'Low'
        WHEN Price BETWEEN 50 AND 200 THEN 'Medium'
        ELSE 'High'
    END AS PriceCategory
FROM products
ORDER BY Price DESC;

-- ---------------------------------------------------------------------------
-- 2. Customers joined to their geography (country / city)
-- ---------------------------------------------------------------------------
SELECT
    c.CustomerID,
    c.CustomerName,
    c.Email,
    c.Gender,
    c.Age,
    g.Country,
    g.City
FROM customers AS c
LEFT JOIN geography AS g
    ON c.GeographyID = g.GeographyID;

-- ---------------------------------------------------------------------------
-- 3. Customer count per country
-- ---------------------------------------------------------------------------
SELECT
    g.Country,
    COUNT(c.CustomerName) AS CustomerCount
FROM customers AS c
LEFT JOIN geography AS g
    ON c.GeographyID = g.GeographyID
GROUP BY g.Country
ORDER BY CustomerCount DESC;

-- ---------------------------------------------------------------------------
-- 4. Customer reviews: collapse the double spaces in ReviewText
-- ---------------------------------------------------------------------------
SELECT
    ReviewID,
    CustomerID,
    ProductID,
    ReviewDate,
    Rating,
    REPLACE(ReviewText, '  ', ' ') AS ReviewText
FROM customer_reviews;

-- ---------------------------------------------------------------------------
-- 5. Engagement data: normalise ContentType and split ViewsClicksCombined
--    into separate Views and Clicks columns (format is 'views-clicks').
-- ---------------------------------------------------------------------------
SELECT
    EngagementID,
    ContentID,
    UPPER(ContentType) AS ContentType,
    Likes,
    EngagementDate,
    CampaignID,
    ProductID,
    LEFT(ViewsClicksCombined, CHARINDEX('-', ViewsClicksCombined) - 1) AS Views,
    RIGHT(
        ViewsClicksCombined,
        LEN(ViewsClicksCombined) - CHARINDEX('-', ViewsClicksCombined)
    ) AS Clicks
FROM engagement_data;

-- ---------------------------------------------------------------------------
-- 6. Customer journey: number the rows per customer and product
-- ---------------------------------------------------------------------------
SELECT
    JourneyID,
    CustomerID,
    ProductID,
    VisitDate,
    Stage,
    Action,
    Duration,
    ROW_NUMBER() OVER (
        PARTITION BY CustomerID, ProductID
        ORDER BY JourneyID
    ) AS RowNum
FROM customer_journey;

-- ---------------------------------------------------------------------------
-- 7. Customer journey: show the duplicate rows
--    A row is a duplicate when JourneyID, CustomerID, ProductID, VisitDate,
--    Stage and Action all repeat.
-- ---------------------------------------------------------------------------
WITH Duplicates AS (
    SELECT
        JourneyID,
        CustomerID,
        ProductID,
        VisitDate,
        Stage,
        Action,
        Duration,
        ROW_NUMBER() OVER (
            PARTITION BY JourneyID, CustomerID, ProductID, VisitDate, Stage, Action
            ORDER BY JourneyID
        ) AS RowNum
    FROM customer_journey
)
SELECT *
FROM Duplicates
WHERE RowNum > 1;

-- ---------------------------------------------------------------------------
-- 8. Customer journey: de-duplicate and fill missing Duration values with
--    the average duration of the same VisitDate
-- ---------------------------------------------------------------------------
SELECT
    JourneyID,
    CustomerID,
    ProductID,
    VisitDate,
    Stage,
    Action,
    COALESCE(Duration, AvgDuration) AS Duration
FROM (
    SELECT
        JourneyID,
        CustomerID,
        ProductID,
        VisitDate,
        Stage,
        Action,
        Duration,
        AVG(Duration) OVER (
            PARTITION BY VisitDate
        ) AS AvgDuration,
        ROW_NUMBER() OVER (
            PARTITION BY CustomerID, ProductID, VisitDate, Stage, Action
            ORDER BY JourneyID
        ) AS RowNum
    FROM customer_journey
) AS SubQuery
WHERE RowNum = 1;
