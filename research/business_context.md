# Day 2 — Business Research & Customer Problem Discovery

## 1. Business Overview

JioMart is an online shopping platform operated by Reliance Retail. It offers groceries, daily essentials, electronics, fashion, home products, and other categories.

Its shopping experience includes product search, product recommendations, shopping lists, and different delivery options.

**Official source:** https://www.jio.com/apps/jiomart/

## 2. Customer Problem Research

Customer feedback and online discussions were explored across the following platforms:

- Google Play Store reviews
- MouthShut
- DesiDime
- Quora
- Public search results and search summaries

The research identified potential problems across different stages of the shopping journey.

### 2.1 JioMart Customer Journey: Pain Points and Potential Improvements

| Shopping Stage | Reported Customer Pain Points | Potential Improvements |
|---|---|---|
| Searching & Browsing | Search issues, empty category pages, poor filtering and difficulty finding products | Improve search relevance, indexing, filtering and inventory visibility |
| Adding to Cart | Items appear available but become unavailable when quantities are changed | Improve stock availability checks and cart validation |
| Checkout & Pricing | Price differences, coupon failures and UPI payment issues | Improve price transparency, coupon error messages and payment reliability |
| Buying & Fulfillment | Order cancellations, late deliveries, missing or damaged items | Improve inventory verification, packing accuracy and delivery updates |
| Post-Order & Refunds | Return issues, refund delays and difficulty reaching customer support | Improve return workflows, refund tracking and customer support |

**Research note:** These are themes identified from public feedback and secondary research. They have not yet been quantified or independently verified across all customers.

## 3. Key Customer Experience Findings

### 3.1 Pre-Purchase Friction

Potential issues include:

- Difficulty finding relevant products.
- Poor search and filtering experiences.
- Products appearing available when stock may not be available.
- Unexpected price changes during checkout.

**Potential business impact:** Customers may experience friction before completing a purchase, potentially reducing add-to-cart activity and conversion.

### 3.2 Checkout Breakdowns

Potential issues include:

- Payment failures or loading problems.
- Unclear payment status.
- Coupons failing without clear explanations.
- Differences between displayed and checkout prices.

**Potential business impact:** Customers may abandon purchases or lose confidence in the checkout experience.

### 3.3 Post-Purchase Trust Gap

Potential issues include:

- Order cancellations.
- Missing or damaged products.
- Delayed refunds.
- Difficult return and customer support processes.

**Potential business impact:** These experiences may reduce customer satisfaction, repeat purchases and long-term retention.

## 4. Strategic Business Opportunities

Apart from customer-level problems, the research also identified broader business opportunities.

These are strategic recommendations and hypotheses, not confirmed internal Reliance Retail priorities.

### 4.1 Sharpen Market Positioning

**Opportunity 1: Focus on planned household shopping**

Position JioMart around value-focused weekly and monthly household shopping rather than competing exclusively on extremely fast impulse deliveries.

Potential benefits:
- Encourage larger household baskets.
- Improve customer retention.
- Differentiate the shopping proposition.

**Opportunity 2: Separate grocery and general merchandise experiences**

Create clearer shopping experiences for daily essentials and other merchandise categories.

Potential benefits:
- Reduce customer confusion.
- Improve category navigation.
- Set clearer delivery expectations.

### 4.2 Leverage Reliance's Offline Retail Network

**Opportunity 1: Develop omnichannel retail experiences**

Explore how physical retail stores could support online fulfillment and inventory coordination.

**Opportunity 2: Introduce Click & Collect**

Allow customers to order online and collect their purchases from participating physical stores.

Potential benefits:
- Greater customer convenience.
- More delivery choices.
- Potential last-mile fulfillment savings.

### 4.3 Improve Retention Economics

**Opportunity 1: Reduce the cost of poor quality**

Focus on reducing operational issues such as incorrect orders, damaged products, failed deliveries and refund delays.

**Opportunity 2: Strengthen customer loyalty**

Explore loyalty benefits and connections across Reliance's retail and digital ecosystem.

Potential benefits:
- Encourage repeat purchases.
- Improve customer lifetime value.
- Reduce dependence on acquisition discounts.

### 4.4 Explore B2B and Kirana Partnerships

Explore how local kirana stores and wholesale distribution partnerships could support fulfillment in selected locations.

Potential benefits:
- Expand geographic reach.
- Improve local availability.
- Explore alternative last-mile fulfillment models.

## 5. Potential Business Problems Identified

Based on the initial research, the following problems are worth investigating:

| Problem | Customer Impact | Potential Business Impact |
|---|---|---|
| Poor product search relevance | Difficulty discovering products | Lower product engagement and add-to-cart activity |
| Stock availability issues | Frustration during shopping | Cart abandonment |
| Checkout and payment problems | Difficulty completing purchases | Lost conversions |
| Fulfillment issues | Poor order experience | Lower satisfaction and retention |
| Refund and return problems | Reduced customer trust | Lower repeat purchase intention |

These are qualitative assessments, not measured business impacts.

## 6. Recommended Problem for the A/B Testing Project

### Selected Problem: Product Search and Discovery

Customers may struggle to find the products they intend to purchase when search results are not sufficiently relevant.

Improving product discovery is a suitable starting point for an A/B testing case study because user interactions and conversion-related outcomes can be measured.

### Proposed Experiment

**Control Group (A):**

Existing product search experience.

**Treatment Group (B):**

An improved search experience designed to provide more relevant product results and better filtering.

### Preliminary Hypothesis

Improving product search relevance will increase the add-to-cart rate among users who perform a product search.

### Candidate Metrics

**Primary metric:**
- Add-to-cart rate among search users.

**Secondary metrics:**
- Purchase conversion rate among search users.
- Product click-through rate.

**Potential guardrail metrics:**
- Search response time.
- Zero-result search rate.
- Product availability.

These metrics will be formally defined during the experiment design phase.

## 7. Research Limitations

- Public reviews represent individual customer experiences.
- Review platforms may contain biased or unrepresentative feedback.
- Search summaries are secondary sources and may not preserve the full original context.
- The frequency and severity of reported issues have not been statistically measured.
- Strategic opportunities are independent recommendations, not confirmed company strategies.
- Internal JioMart customer, transaction, inventory and experiment data are not available.
- Any simulated experiment data used in this project will be clearly labelled.

## 8. Project Direction

This project will be developed as an independent product analytics case study from the perspective of a Product Data Analyst working on JioMart's product experience.

The objective is to investigate customer problems, define measurable product metrics, design an A/B testing experiment, analyze data using SQL and Python, and make evidence-based product recommendations.

## 9. Project Status

Business research and customer problem discovery.

**Selected direction:** Product Search & Discovery Optimization through A/B Testing.
