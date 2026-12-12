# JioMart Product Discovery Experiment Tracking Plan

## 1. Project Context

This tracking plan supports an independent product analytics case study focused on improving product discovery in JioMart's online shopping experience.

The proposed experiment investigates whether improved search relevance, combined with awareness of local product availability, can improve add-to-cart behaviour among customers who search for products.

This is an educational proposal, not an actual JioMart experiment. No internal JioMart data or systems are being used.

## 2. Experiment Objective

Evaluate whether an improved product search ranking experience increases the add-to-cart rate among eligible search users.

## 3. Customer Journey

1. Customer enters their delivery PIN code.
2. Customer searches for a product.
3. Experiment assigns the customer to Control or Treatment.
4. Search results are displayed.
5. Product availability is evaluated for the delivery location.
6. Customer clicks a product.
7. Customer adds a product to the cart.
8. Customer completes a purchase.

## 4. Proposed Event Tracking Schema

| Event | Important properties | Purpose |
|---|---|---|
| experiment_assigned | user_id, experiment_group, timestamp | Record experiment allocation |
| search_performed | user_id, search_query, pincode, timestamp | Understand search behaviour |
| search_results_displayed | user_id, result_count, pincode, timestamp | Measure search-result quality |
| product_clicked | user_id, product_id, experiment_group | Measure product interest |
| add_to_cart | user_id, product_id, quantity | Measure primary outcome |
| purchase_completed | user_id, order_id, order_value | Measure purchase conversion |
| product_unavailable | user_id, product_id, pincode | Identify local availability friction |

These are proposed event names and properties, not verified JioMart tracking specifications.

## 5. Experiment Assignment Rules

- Randomization unit: Unique user.
- Allocation: 50% Control and 50% Treatment.
- Control: Existing search ranking.
- Treatment: Improved search relevance and ranking.
- A user should remain in the originally assigned group throughout the experiment.
- Other experience elements should remain consistent between groups wherever possible.

## 6. JioMart-Specific Context

The proposed tracking design considers:

- PIN-code-level product availability.
- Grocery and household essentials search behaviour.
- Product relevance and customer intent.
- Potential friction caused by unavailable products.
- The relationship between product discovery and purchase completion.

PIN-code and inventory fields must be included only when supported by the eventual dataset.

## 7. Data Quality Checks

Before analyzing the experiment, verify:

- No duplicate experiment assignments per user.
- Both experiment groups contain eligible users.
- Randomization is approximately balanced.
- No user switches experiment groups.
- Event timestamps are valid.
- Product and user identifiers are consistent.
- Missing PIN-code or inventory information is documented.
- Search events can be connected to downstream product and cart events.

## 8. Success Measurement

Primary metric:
- Add-to-cart rate among eligible search users.

Secondary metrics:
- Product click-through rate.
- Purchase conversion rate.

Guardrail metrics:
- Search latency.
- Zero-result rate.
- Product availability.

The final calculations depend on the actual fields available in the analysis dataset.

## 9. Expected Business Value

If the improved discovery experience produces a statistically credible increase in add-to-cart rate without harming guardrail metrics, it may justify further investigation and a controlled rollout proposal.

The analysis will also investigate whether local availability affects the relationship between search relevance and customer behaviour.

## 10. Case Study Disclaimer

This is an independent educational portfolio project. It is not affiliated with, commissioned by, or endorsed by JioMart or Reliance Retail. Proposed events, features and experimental results must not be interpreted as actual internal company data or product changes.