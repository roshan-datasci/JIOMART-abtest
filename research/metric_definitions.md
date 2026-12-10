# Metrics Definition & Measurement

## 1. Experiment Objective

Evaluate whether improving product search relevance increases add-to-cart activity among eligible search users.

## 2. Primary Metric

### Add-to-Cart Rate

**Definition:** Percentage of eligible search users who add at least one product to their cart after performing a search.

**Formula:**

Add-to-Cart Rate = (Unique search users who add to cart / Unique eligible search users) × 100

**Example:**
- Eligible search users: 1,000
- Users who add to cart: 250
- Add-to-cart rate: 25%

## 3. Secondary Metrics

### Product Click-Through Rate (CTR)

**Definition:** Percentage of eligible search users who click at least one product from search results.

Formula = (Unique search users who click a product / Unique eligible search users) × 100

### Purchase Conversion Rate

**Definition:** Percentage of eligible search users who complete at least one purchase within the defined measurement window.

Formula = (Unique search users who purchase / Unique eligible search users) × 100

## 4. Guardrail Metrics

### Search Latency
Measures the time taken to return search results. Monitor median and 95th-percentile latency.

### Zero-Result Rate
Percentage of search queries that return no products.

Formula = (Searches returning zero products / Total searches) × 100

### Product Availability
Measures whether products displayed in search results are available for purchase.

The exact calculation will depend on available inventory and product availability data.

## 5. Measurement Principles

- Use consistent metric definitions for Control and Treatment.
- Use unique users for user-level conversion metrics.
- Maintain consistent measurement windows.
- Avoid counting the same user multiple times in user-level numerators.
- Validate event tracking before calculating results.
- Ensure metric calculations use fields actually available in the dataset.

## 6. Data Limitations

The proposed metrics require suitable event tracking and, for some guardrails, additional performance or inventory data.

The project uses an independent educational case study. No actual JioMart internal customer or experiment data is assumed.

## 7. Current Status

Initial metric definitions and formulas documented. SQL implementation, data validation, and measurement-window finalization remain pending.