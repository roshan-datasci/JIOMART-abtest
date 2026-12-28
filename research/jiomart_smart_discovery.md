# Product Discovery & Conversion Optimization at JioMart

## JioMart Smart Discovery — Business Context and Product Scenario

**Project Type:** Independent Educational Product Analytics Case Study

**Company Context:** JioMart — Reliance Retail

**Domain:** Grocery and Household Essentials E-commerce

**Analysis Approach:** Simulated A/B Testing and Product Analytics

**Data Classification:** Synthetic Data — Not Actual JioMart Internal Data

---

## 1. Project Overview

This project explores how product discovery and search relevance could be improved in a grocery and household essentials shopping experience using product analytics and controlled experimentation.

The case study uses JioMart as its business context because grocery shopping involves specific customer requirements such as regional product varieties, familiar brands, pack sizes, price sensitivity and location-based product availability.

The proposed solution is called **JioMart Smart Discovery**.

The objective is to simulate how a Product Data Analyst could evaluate a search-ranking improvement through an A/B testing framework.

This is an independent educational project. It is not commissioned by, affiliated with or conducted using internal data from JioMart or Reliance Retail.

---

## 2. JioMart Business Context

JioMart operates in the Indian retail and e-commerce ecosystem, where customers shop for everyday grocery products, household essentials and other merchandise.

Grocery product discovery has some distinctive characteristics:

- Customers may search using regional product names.
- The same product category can contain multiple varieties.
- Customers compare different brands and pack sizes.
- Price and value influence purchasing decisions.
- Product availability can differ by PIN code.
- Customers may need suitable alternatives when a requested product is unavailable.

These characteristics make search relevance an interesting product analytics problem in the grocery retail domain.

---

## 3. Business Problem

Customers searching for grocery and household essentials may not always find the most relevant products quickly.

For example:

A customer searching for "Ponni rice" may expect Ponni rice varieties rather than unrelated rice products.

A customer searching for "Atta 5kg" expects wheat flour in a particular pack size.

A customer searching for "Toor dal" expects the relevant pulse category rather than unrelated grocery products.

A basic search-ranking approach may not adequately prioritize all these customer requirements.

This could create product discovery friction and potentially reduce product engagement and add-to-cart activity.

### Business Question

**Can an improved product search-ranking experience increase add-to-cart conversion among customers searching for grocery and household essentials?**

---

## 4. Proposed Product Solution: JioMart Smart Discovery

JioMart Smart Discovery is a proposed search-ranking improvement designed for this simulated case study.

The proposed solution considers several product relevance dimensions.

### 4.1 Search Intent Understanding

Understand what customers are trying to find rather than relying only on exact keyword matching.

Examples:

- Ponni rice
- Idli rice
- Sona Masoori rice
- Toor dal
- Sunflower oil
- Wheat atta

### 4.2 Regional Product Terminology

Account for regional product names and common spelling variations.

| Search Query | Intended Product |
|---|---|
| Ponni rice | Ponni rice |
| Ponni arisi | Ponni rice |
| Idli rice | Rice suitable for idli preparation |
| Atta 5kg | Wheat flour, 5 kg pack |
| Toor dal | Toor dal |

These examples represent illustrative query mappings for the simulation.

### 4.3 Brand and Pack-Size Relevance

Consider customer requirements such as:

- Preferred brand.
- Product variety.
- Pack size.
- Product category.
- Price per unit.

For example, a customer searching for "atta 5kg" should see relevant 5 kg wheat flour products ranked appropriately.

### 4.4 PIN-Code-Based Product Availability

Grocery shopping depends on local serviceability and inventory.

The proposed simulation will include PIN-code-specific product availability.

For example, the availability of a product may differ between two illustrative service locations.

Both experiment groups will use the same availability information so that the primary experiment isolates the impact of search ranking.

### 4.5 Relevant Alternatives

If a requested product is unavailable, the proposed experience may identify suitable alternatives based on product category and customer intent.

This is a future product opportunity and is not part of the primary ranking experiment unless separately tested.

---

## 5. Proposed A/B Testing Experiment

The experiment evaluates whether improved product relevance can increase customer engagement and conversion.

### Control Group — Baseline Search Ranking

Customers receive results through a simulated basic search-ranking method using keyword matching and popularity.

### Treatment Group — Smart Discovery Ranking

Customers receive results through a simulated relevance-based ranking method.

The ranking considers:

- Query intent.
- Product category.
- Product attributes.
- Brand matching.
- Pack-size matching.

### Experimental Controls

Both groups will use:

- The same synthetic product catalogue.
- The same product prices.
- The same PIN-code inventory.
- The same product eligibility rules.
- The same experiment duration.
- The same customer allocation methodology.

Only the search-ranking approach will change.

### Randomization

- Randomization unit: User.
- Allocation: 50% Control and 50% Treatment.
- Each eligible user remains in the assigned experiment group.

---

## 6. Illustrative Product Search Scenarios

| Search Query | Category | Expected Product Relevance |
|---|---|---|
| Ponni rice | Rice | Ponni rice varieties |
| Idli rice | Rice | Idli rice varieties |
| Sona Masoori | Rice | Sona Masoori rice |
| Basmati rice 5kg | Rice | Basmati rice, 5 kg |
| Atta 5kg | Flour | Wheat flour, 5 kg |
| Toor dal 1kg | Pulses | Toor dal, 1 kg |
| Sunflower oil | Cooking Oil | Sunflower cooking oil |
| Milk 1 litre | Dairy | Milk, 1 litre |
| Detergent 1kg | Cleaning | Detergent, 1 kg |
| Shampoo | Personal Care | Relevant shampoo products |

All product records and search scenarios will be illustrative synthetic examples, not representations of actual JioMart catalogue listings.

---

## 7. Experiment Metrics

### 7.1 Primary Metric: Add-to-Cart Rate

Measures the percentage of eligible search users who add at least one product to their cart.

Formula:

Add-to-Cart Rate = Unique Eligible Search Users with at Least One Add-to-Cart Event / Total Eligible Search Users × 100

### 7.2 Secondary Metrics

**Product Click-Through Rate**

Measures the percentage of eligible search users who click at least one product.

**Purchase Conversion Rate**

Measures the percentage of eligible search users who complete at least one purchase within the defined measurement window.

**Revenue per Eligible Search User**

Measures total attributed revenue divided by the number of eligible search users.

### 7.3 Guardrail Metrics

- Zero-result search rate.
- Product unavailability rate.
- Median search response latency.
- 95th percentile search response latency.

These guardrails help ensure that an improvement in product discovery does not compromise the wider search experience.

---

## 8. Expected Business Value

If the proposed search-ranking improvement performs well in a properly conducted experiment, potential business benefits could include:

1. Better product discovery.
2. More relevant product engagement.
3. Increased add-to-cart activity.
4. Improved search-to-purchase conversion.
5. Reduced customer friction during grocery shopping.
6. Better use of local product availability information.

These are potential benefits to investigate, not confirmed outcomes for JioMart.

---

## 9. Data and Simulation Strategy

The experiment will use synthetic datasets designed to represent a grocery product discovery journey.

The planned data will include:

- Product catalogue.
- Product category and brand information.
- Product pack sizes and prices.
- PIN-code inventory information.
- Experiment assignments.
- Customer search events.
- Search result impressions and positions.
- Product clicks.
- Add-to-cart events.
- Purchase events.

The simulation will model customer interactions with products based on search relevance and ranking.

The treatment effect should emerge from the simulated product-ranking mechanism rather than being directly assigned as a higher conversion probability.

All assumptions will be documented so that the analysis can be independently understood and reproduced.

---

## 10. Project Limitations and Transparency

This is an independent educational case study.

The project does not use:

- JioMart internal customer data.
- Confidential Reliance Retail business information.
- Actual JioMart experiment assignments.
- Verified JioMart search-ranking algorithms.
- Actual JioMart product inventory records.

The product catalogue, customer behaviour, inventory and experiment results are simulated.

Therefore, the results cannot be interpreted as actual JioMart performance or evidence of real-world business impact.

The purpose is to demonstrate product analytics methodology and the ability to design and evaluate a realistic grocery product experiment.

---

## 11. Final Project Objective

Demonstrate how a Product Data Analyst can:

1. Understand a grocery retail business problem.
2. Translate customer discovery challenges into a product hypothesis.
3. Design a controlled A/B experiment.
4. Build realistic synthetic product and behavioural datasets.
5. Analyse search and conversion performance using Python and SQL.
6. Evaluate statistical significance and confidence intervals.
7. Monitor business guardrails.
8. Translate analytical findings into product recommendations.

**Final Objective:**

Evaluate whether a proposed Smart Discovery search-ranking experience can improve grocery product discovery and customer conversion in a simulated JioMart business scenario.

---

**Project Status:** Independent simulated product analytics case study.

**Day 14 Deliverable:** JioMart-specific business context and Smart Discovery product scenario.