
-- ============================================================
-- JioMart Smart Discovery Experiment
-- SQL Analysis
-- SQL Dialect: PostgreSQL
-- Independent Educational Case Study
-- ============================================================


-- QUERY 1: Experiment Assignment Distribution
-- Check the number of users in each experiment group.

SELECT
    experiment_group,
    COUNT(DISTINCT user_id) AS total_users
FROM experiment_assignments
GROUP BY experiment_group
ORDER BY experiment_group;


-- QUERY 2: Check Duplicate Experiment Assignments
-- Each user should have one assignment per experiment.

SELECT
    user_id,
    experiment_id,
    COUNT(*) AS assignment_count
FROM experiment_assignments
GROUP BY user_id, experiment_id
HAVING COUNT(*) > 1;


-- QUERY 3: Search Activity by Experiment Group
-- Understand search behaviour across Control and Treatment.

SELECT
    ea.experiment_group,
    COUNT(se.search_id) AS total_searches,
    COUNT(DISTINCT se.user_id) AS unique_search_users
FROM experiment_assignments ea
JOIN search_events se
    ON ea.user_id = se.user_id
    AND ea.experiment_id = se.experiment_id
WHERE se.event_timestamp >= ea.assignment_timestamp
GROUP BY ea.experiment_group
ORDER BY ea.experiment_group;


-- QUERY 4: Add-to-Cart Users by Experiment Group
-- Preliminary user-level cart activity.
-- This query does not yet restrict the population to search users.

SELECT
    ea.experiment_group,
    COUNT(DISTINCT ea.user_id) AS assigned_users,
    COUNT(DISTINCT pi.user_id) AS users_who_added_to_cart
FROM experiment_assignments ea
LEFT JOIN product_interactions pi
    ON ea.user_id = pi.user_id
    AND ea.experiment_id = pi.experiment_id
    AND pi.event_name = 'add_to_cart'
    AND pi.event_timestamp >= ea.assignment_timestamp
GROUP BY ea.experiment_group
ORDER BY ea.experiment_group;


-- QUERY 5: Primary Metric
-- Search-to-Add-to-Cart Rate by Experiment Group.
--
-- Eligible population:
-- Users with at least one search after assignment.
--
-- Conversion:
-- At least one add-to-cart event within 7 days
-- after a qualifying search.
--
-- Each eligible user is counted only once.

WITH eligible_search_users AS (
    SELECT DISTINCT
        ea.user_id,
        ea.experiment_id,
        ea.experiment_group
    FROM experiment_assignments ea
    JOIN search_events se
        ON ea.user_id = se.user_id
        AND ea.experiment_id = se.experiment_id
    WHERE se.event_timestamp >= ea.assignment_timestamp
),

user_conversion AS (
    SELECT
        esu.user_id,
        esu.experiment_id,
        esu.experiment_group,

        CASE
            WHEN EXISTS (
                SELECT 1
                FROM search_events se
                JOIN product_interactions pi
                    ON se.user_id = pi.user_id
                    AND se.experiment_id = pi.experiment_id
                WHERE se.user_id = esu.user_id
                  AND se.experiment_id = esu.experiment_id
                  AND se.event_timestamp >= (
                      SELECT ea.assignment_timestamp
                      FROM experiment_assignments ea
                      WHERE ea.user_id = esu.user_id
                        AND ea.experiment_id = esu.experiment_id
                  )
                  AND pi.event_name = 'add_to_cart'
                  AND pi.event_timestamp >= se.event_timestamp
                  AND pi.event_timestamp < se.event_timestamp
                      + INTERVAL '7 days'
            )
            THEN 1
            ELSE 0
        END AS added_to_cart

    FROM eligible_search_users esu
)

SELECT
    experiment_group,
    COUNT(*) AS eligible_search_users,
    SUM(added_to_cart) AS converted_users,
    ROUND(
        100.0 * SUM(added_to_cart) / NULLIF(COUNT(*), 0),
        2
    ) AS add_to_cart_rate_percent
FROM user_conversion
GROUP BY experiment_group
ORDER BY experiment_group;


-- QUERY 6: Search Activity by Delivery PIN Code
-- Explore local search behaviour.

SELECT
    pincode,
    COUNT(*) AS total_searches,
    COUNT(DISTINCT user_id) AS unique_users,
    ROUND(AVG(result_count), 2) AS average_results
FROM search_events
WHERE pincode IS NOT NULL
GROUP BY pincode
ORDER BY total_searches DESC;


-- QUERY 7: Product Unavailability by Experiment Group
-- Investigate a JioMart-specific operational concern.

SELECT
    ea.experiment_group,
    COUNT(*) AS unavailable_product_events,
    COUNT(DISTINCT pi.user_id) AS affected_users
FROM experiment_assignments ea
JOIN product_interactions pi
    ON ea.user_id = pi.user_id
    AND ea.experiment_id = pi.experiment_id
WHERE pi.event_name = 'product_unavailable'
GROUP BY ea.experiment_group
ORDER BY ea.experiment_group;


-- QUERY 8: Purchase Activity by Experiment Group
-- Explore downstream purchase behaviour.

SELECT
    ea.experiment_group,
    COUNT(DISTINCT ea.user_id) AS assigned_users,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT o.user_id) AS purchasing_users,
    ROUND(
        SUM(o.order_value),
        2
    ) AS total_order_value
FROM experiment_assignments ea
LEFT JOIN orders o
    ON ea.user_id = o.user_id
    AND ea.experiment_id = o.experiment_id
    AND o.purchase_timestamp >= ea.assignment_timestamp
GROUP BY ea.experiment_group
ORDER BY ea.experiment_group;


-- ============================================================
-- ANALYTICAL NOTES
-- ============================================================
--
-- 1. Query 5 is the primary metric calculation.
-- 2. The 7-day conversion window is a proposed assumption.
-- 3. Cart events are linked to users, not individual searches.
--    Therefore, attribution to a specific search is not possible.
-- 4. Query 8 is exploratory; it does not yet calculate
--    purchase conversion among eligible search users.
-- 5. PIN-code and availability analysis depends on data quality.
-- 6. No real JioMart internal data is represented here.
--
-- ============================================================
-- End of SQL Analysis
-- ============================================================
