# JioMart Experiment Data Architecture

## 1. Objective

Define the data architecture required to evaluate the proposed JioMart Smart Discovery experiment.

The architecture connects customer search behaviour, experiment assignment, product interactions and purchase outcomes.

This is a proposed educational architecture, not a representation of JioMart's actual internal infrastructure.

## 2. Required Datasets

### A. Experiment Assignments

Purpose: Identify which experiment group each eligible user belongs to.

Proposed fields:
- user_id
- experiment_id
- experiment_group
- assignment_timestamp

### B. Search Events

Purpose: Understand how customers search for products.

Proposed fields:
- event_id
- user_id
- search_query
- pincode
- result_count
- event_timestamp

### C. Product Interactions

Purpose: Measure engagement with search results.

Proposed fields:
- event_id
- user_id
- product_id
- event_name
- experiment_group
- event_timestamp

Example events:
- product_clicked
- add_to_cart
- product_unavailable

### D. Orders

Purpose: Measure downstream purchase behaviour.

Proposed fields:
- order_id
- user_id
- order_value
- purchase_timestamp

## 3. Data Relationships

- Experiment assignments connect users to their assigned groups.
- Search events connect user activity to search queries and locations.
- Product interactions connect search behaviour to product engagement.
- Orders connect user activity to purchase outcomes.

The user_id field is the proposed common identifier across these datasets.

## 4. JioMart-Specific Analytical Opportunities

### Local Availability

Investigate whether product availability differs across delivery PIN codes.

### Search Intent

Identify frequently searched product categories and search patterns.

### Product Discovery

Evaluate whether improved search ranking increases product engagement.

### Conversion Funnel

Understand the transition from search to product click, add-to-cart and purchase.

## 5. Data Quality Requirements

- Consistent user identifiers.
- Valid event timestamps.
- Unique experiment assignments.
- Correct experiment group labels.
- Consistent event naming.
- Reliable links between product interactions and users.
- Valid order identifiers.
- Documented missing values.

## 6. Analytical Output

The integrated dataset should support:

- Add-to-cart rate comparison.
- Product click-through rate comparison.
- Purchase conversion comparison.
- Search behaviour analysis.
- PIN-code-level exploratory analysis where sufficient data exists.
- Experiment guardrail monitoring.

## 7. Case Study Disclaimer

This architecture is an independent educational proposal. It does not represent JioMart's actual databases, infrastructure or internal data collection practices.