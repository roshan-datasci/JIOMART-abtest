# Day 5: A/B Experiment Design

## Experiment Title
Product Search & Discovery Optimization

## 1. Business Problem
Customer research identified potential friction in JioMart's product discovery experience, including poor search relevance and difficulty finding products.

These findings motivate an experiment to investigate whether improved search relevance can increase customer engagement and add-to-cart activity.

## 2. Experiment Objective
Evaluate whether improving product search relevance increases the add-to-cart rate among customers who use search.

## 3. Experiment Hypothesis

**Null Hypothesis (H0):** There is no difference in add-to-cart rate between customers exposed to the existing search experience and customers exposed to improved search relevance.

**Alternative Hypothesis (H1):** Customers exposed to improved search relevance have a higher add-to-cart rate than customers exposed to the existing search experience.

## 4. Experiment Variants

**Group A — Control**
- Existing product search experience.
- Existing search ranking and relevance logic.

**Group B — Treatment**
- Improved product search relevance.
- Improved product ranking.
- Other search features remain unchanged.

## 5. Target Population
Customers who perform product searches on the platform.

## 6. Randomization
- Randomization unit: User.
- Proposed allocation: 50% Control and 50% Treatment.
- Each user should consistently receive the same assigned experience throughout the experiment.

## 7. Candidate Metrics

**Primary Metric**
- Add-to-cart rate among eligible search users.

**Secondary Metrics**
- Purchase conversion rate.
- Product click-through rate.

**Guardrail Metrics**
- Search latency.
- Zero-result rate.
- Product availability.

Exact metric definitions and calculation methods will be documented during metric design.

## 8. Expected Business Impact
If improved search relevance increases add-to-cart activity without negatively affecting guardrail metrics, the business may consider implementing the improved search experience more broadly.

## 9. Data and Research Limitations
This is an independent educational case study and is not affiliated with JioMart or Reliance Retail.

The experiment is a proposed design, not an actual experiment conducted on JioMart customers. Any subsequent simulated data and results will be clearly labelled as simulated.

## 10. Current Status
Experiment concept and initial hypothesis defined. Metric definitions, sample size, experiment duration, and statistical analysis remain to be completed.