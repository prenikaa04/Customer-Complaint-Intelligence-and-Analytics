-- Creating the complaints table with corrected data types

CREATE TABLE complaints (
    date_received DATE,
    product TEXT,
    sub_product TEXT,
    issue TEXT,
    sub_issue TEXT,
    company_public_response TEXT,
    company TEXT,
    state TEXT,
    zip_code TEXT,
    submitted_via TEXT,
    date_sent_to_company DATE,
    company_response_to_consumer TEXT,
    timely_response TEXT,
    complaint_id BIGINT,
    complaint_year INTEGER,
    complaint_month INTEGER,
    complaint_month_name TEXT,
    complaint_quarter INTEGER,
    complaint_day TEXT,
    days_to_company INTEGER,
    forwarding_delay_category TEXT
);



-- Checking the total number of imported complaints

SELECT COUNT(*) AS total_complaints
FROM complaints;



-- Checking the imported table structure

SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_name = 'complaints'
ORDER BY ordinal_position;



-- Previewing the first 10 imported complaints

SELECT *
FROM complaints
LIMIT 10;


-- Analysing complaint distribution across products

SELECT
    product,
    COUNT(*) AS total_complaints,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS complaint_percentage
FROM complaints
GROUP BY product
ORDER BY total_complaints DESC;


-- Identifying the top 10 complaint issues

SELECT
    issue,
    COUNT(*) AS total_complaints,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM complaints),
        2
    ) AS complaint_percentage
FROM complaints
GROUP BY issue
ORDER BY total_complaints DESC
LIMIT 10;



-- Analysing complaint distribution across companies

SELECT
    company,
    COUNT(*) AS total_complaints,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM complaints),
        2
    ) AS complaint_percentage
FROM complaints
GROUP BY company
ORDER BY total_complaints DESC
LIMIT 10;



-- Analysing company response outcomes

SELECT
    company_response_to_consumer,
    COUNT(*) AS total_complaints,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM complaints),
        2
    ) AS complaint_percentage
FROM complaints
GROUP BY company_response_to_consumer
ORDER BY total_complaints DESC;



-- Analysing response timeliness across products

SELECT
    product,
    COUNT(*) AS total_complaints,
    COUNT(*) FILTER (WHERE timely_response = 'Yes') AS timely_responses,
    COUNT(*) FILTER (WHERE timely_response = 'No') AS untimely_responses,
    ROUND(
        COUNT(*) FILTER (WHERE timely_response = 'No') * 100.0
        / COUNT(*),
        2
    ) AS untimely_response_percentage
FROM complaints
GROUP BY product
ORDER BY untimely_response_percentage DESC;




-- Analysing complaint forwarding delays across products

SELECT
    product,
    COUNT(*) AS total_complaints,
    COUNT(*) FILTER (WHERE days_to_company > 7) AS delayed_complaints,
    ROUND(
        COUNT(*) FILTER (WHERE days_to_company > 7) * 100.0
        / COUNT(*),
        2
    ) AS delayed_complaint_percentage,
    ROUND(AVG(days_to_company), 2) AS average_forwarding_days
FROM complaints
GROUP BY product
ORDER BY delayed_complaint_percentage DESC;




-- Analysing untimely response rates across states

SELECT
    state,
    COUNT(*) AS total_complaints,
    COUNT(*) FILTER (WHERE timely_response = 'No') AS untimely_responses,
    ROUND(
        COUNT(*) FILTER (WHERE timely_response = 'No') * 100.0
        / COUNT(*),
        2
    ) AS untimely_response_percentage
FROM complaints
WHERE state IS NOT NULL
GROUP BY state
HAVING COUNT(*) >= 500
ORDER BY untimely_response_percentage DESC
LIMIT 10;



-- Ranking companies by complaint volume within each product

WITH company_product_counts AS (
    SELECT
        product,
        company,
        COUNT(*) AS total_complaints
    FROM complaints
    GROUP BY product, company
),
ranked_companies AS (
    SELECT
        product,
        company,
        total_complaints,
        RANK() OVER (
            PARTITION BY product
            ORDER BY total_complaints DESC
        ) AS company_rank
    FROM company_product_counts
)
SELECT
    product,
    company,
    total_complaints,
    company_rank
FROM ranked_companies
WHERE company_rank <= 3
ORDER BY product, company_rank;



-- Analysing monthly complaint trends and month-over-month changes

WITH monthly_complaints AS (
    SELECT
        DATE_TRUNC('month', date_received)::DATE AS complaint_month,
        COUNT(*) AS total_complaints
    FROM complaints
    GROUP BY DATE_TRUNC('month', date_received)
),
monthly_comparison AS (
    SELECT
        complaint_month,
        total_complaints,
        LAG(total_complaints) OVER (
            ORDER BY complaint_month
        ) AS previous_month_complaints
    FROM monthly_complaints
)
SELECT
    complaint_month,
    total_complaints,
    previous_month_complaints,
    total_complaints - previous_month_complaints AS complaint_change,
    ROUND(
        (total_complaints - previous_month_complaints) * 100.0
        / NULLIF(previous_month_complaints, 0),
        2
    ) AS month_over_month_change_percentage
FROM monthly_comparison
ORDER BY complaint_month;


-- Analysing cumulative complaint concentration across companies

WITH company_complaints AS (
    SELECT
        company,
        COUNT(*) AS total_complaints
    FROM complaints
    GROUP BY company
),
company_ranking AS (
    SELECT
        company,
        total_complaints,
        DENSE_RANK() OVER (
            ORDER BY total_complaints DESC
        ) AS company_rank,
        SUM(total_complaints) OVER (
            ORDER BY total_complaints DESC, company
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS cumulative_complaints
    FROM company_complaints
)
SELECT
    company,
    total_complaints,
    company_rank,
    cumulative_complaints,
    ROUND(
        cumulative_complaints * 100.0 /
        (SELECT COUNT(*) FROM complaints),
        2
    ) AS cumulative_complaint_percentage
FROM company_ranking
WHERE company_rank <= 20
ORDER BY company_rank, company;



-- Classifying complaint outcomes into broader categories

SELECT
    CASE
        WHEN company_response_to_consumer IN (
            'Closed with explanation',
            'Closed with non-monetary relief',
            'Closed with monetary relief'
        ) THEN 'Closed Complaints'
        WHEN company_response_to_consumer = 'In progress'
            THEN 'In Progress'
        WHEN company_response_to_consumer = 'Untimely response'
            THEN 'Untimely Responses'
        ELSE 'Other / Unclassified'
    END AS response_category,
    COUNT(*) AS total_complaints,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM complaints),
        2
    ) AS complaint_percentage
FROM complaints
GROUP BY response_category
ORDER BY total_complaints DESC;



-- Analysing company response outcomes across product categories

SELECT
    product,
    COUNT(*) AS total_complaints,

    COUNT(*) FILTER (
        WHERE company_response_to_consumer = 'Closed with monetary relief'
    ) AS monetary_relief,

    COUNT(*) FILTER (
        WHERE company_response_to_consumer = 'Closed with non-monetary relief'
    ) AS non_monetary_relief,

    COUNT(*) FILTER (
        WHERE company_response_to_consumer = 'Closed with explanation'
    ) AS closed_with_explanation,

    ROUND(
        COUNT(*) FILTER (
            WHERE company_response_to_consumer = 'Closed with monetary relief'
        ) * 100.0 / COUNT(*),
        2
    ) AS monetary_relief_percentage

FROM complaints
GROUP BY product
ORDER BY monetary_relief_percentage DESC;
