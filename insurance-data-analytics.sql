DROP TABLE IF EXISTS car_insurance;

CREATE TABLE car_insurance (
    id TEXT,
    birth_date TEXT,
    week_name VARCHAR(50),
    car_color VARCHAR(50),
    car_make VARCHAR(50),
    car_model VARCHAR(100),
    car_use VARCHAR(50),
    car_year TEXT,
    coverage_zone VARCHAR(50),
    education VARCHAR(100),
    gender TEXT,
    marital_status TEXT,
    parent TEXT,
    claim_amount NUMERIC(12,2),
    claim_frequency TEXT,
    household_income NUMERIC(12,2),
    kids_driving TEXT
);

SELECT * FROM car_insurance
SELECT COUNT(*) FROM car_insurance

--1. Count the number of customers by gender.
SELECT * FROM car_insurance

SELECT
    gender,
    COUNT(*) AS total_customers
FROM car_insurance
GROUP BY gender
ORDER BY total_customers DESC;

--2. Count the number of customers by marital status.
SELECT * FROM car_insurance


--3. Find customers who have made more than one claim.
SELECT * FROM car_insurance

SELECT
    id,
    claim_frequency,
FROM car_insurance
WHERE claim_frequency > 1;

--4. Display all customers whose claim amount is greater than the average claim amount.
SELECT * FROM car_insurance

SELECT *
FROM car_insurance
WHERE claim_amount >
(
    SELECT AVG(claim_amount)
    FROM car_insurance
);

--5. Find the top 10 customers with the highest claim amounts.
SELECT * FROM car_insurance

SELECT
    id,
    claim_amount
FROM car_insurance
ORDER BY claim_amount DESC
LIMIT 10;

--6. Calculate the total claim amount for each car make.
SELECT * FROM car_insurance

SELECT
    car_make,
    SUM(claim_amount) AS total_claim_amount
FROM car_insurance
GROUP BY car_make
ORDER BY total_claim_amount DESC;

--7. Find the average household income by education level.
SELECT * FROM car_insurance

SELECT
    education,
    ROUND(AVG(household_income),2) AS avg_household_income
FROM car_insurance
GROUP BY education
ORDER BY avg_household_income DESC;

--8. Calculate the average claim amount by gender.
SELECT * FROM car_insurance

SELECT
    gender,
    ROUND(AVG(claim_amount),2) AS avg_claim_amount
FROM car_insurance
GROUP BY gender;

--9. Find the number of customers in each coverage zone.
SELECT * FROM car_insurance

SELECT
    coverage_zone,
    COUNT(*) AS total_customers
FROM car_insurance
GROUP BY coverage_zone
ORDER BY total_customers DESC;

--10. Identify the car model with the highest total claim amount.
SELECT * FROM car_insurance

SELECT
    car_model,
    SUM(claim_amount) AS total_claim_amount
FROM car_insurance
GROUP BY car_model
ORDER BY total_claim_amount DESC
LIMIT 1;

--11. Find the average claim amount for each car use (Private vs Commercial).
SELECT * FROM car_insurance

SELECT
    car_use,
    ROUND(AVG(claim_amount),2) AS avg_claim_amount
FROM car_insurance
GROUP BY car_use
ORDER BY avg_claim_amount DESC;

--12. Display the top 5 car brands with the highest average claim amount.
SELECT * FROM car_insurance

SELECT
    car_make,
    ROUND(AVG(claim_amount),2) AS avg_claim_amount
FROM car_insurance
GROUP BY car_make
ORDER BY avg_claim_amount DESC
LIMIT 5;

--13. Rank customers based on claim amount using RANK().
SELECT * FROM car_insurance

SELECT
    id,
    claim_amount,
    RANK() OVER(ORDER BY claim_amount DESC) AS claim_rank
FROM car_insurance;

--14. Find the top customer in each coverage zone using ROW_NUMBER().
SELECT * FROM car_insurance

SELECT *
FROM
(
    SELECT
        id,
        coverage_zone,
        claim_amount,
        ROW_NUMBER() OVER
        (
            PARTITION BY coverage_zone
            ORDER BY claim_amount DESC
        ) AS rn
    FROM car_insurance
) t
WHERE rn = 1;

--15. Calculate each customer's percentage contribution to the total claim amount.
SELECT * FROM car_insurance

SELECT
    id,
    claim_amount,
    ROUND(
        (claim_amount * 100.0) /
        SUM(claim_amount) OVER(),
        2
    ) AS contribution_percentage
FROM car_insurance
ORDER BY contribution_percentage DESC;

--16. Find customers whose household income is above the average household income of their education level.
SELECT * FROM car_insurance

SELECT
    id,
    education,
    household_income
FROM car_insurance c
WHERE household_income >
(
    SELECT AVG(household_income)
    FROM car_insurance
    WHERE education = c.education
);

--17. Rank car makes by total claim amount using DENSE_RANK().
SELECT * FROM car_insurance

SELECT
    car_make,
    total_claim_amount,
    DENSE_RANK() OVER(ORDER BY total_claim_amount DESC) AS make_rank
FROM
(
    SELECT
        car_make,
        SUM(claim_amount) AS total_claim_amount
    FROM car_insurance
    GROUP BY car_make
) t;
