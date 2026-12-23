# JioMart A/B Testing — Guardrail Analysis

## 1. Objective

Evaluate whether the proposed JioMart Smart Discovery search-ranking experience improves the primary metric without introducing negative effects on important search and product availability indicators.

This is an independent educational case study using simulated data. It is not an actual JioMart experiment and does not use internal JioMart data.

## 2. Confidence Interval Analysis

The observed add-to-cart rate was:

- Control: 24.30%
- Treatment: 28.90%
- Absolute uplift: +4.60 percentage points

The estimated 95% confidence interval for the absolute uplift was:

- Lower bound: +2.67 percentage points
- Upper bound: +6.53 percentage points

The confidence interval does not include zero, supporting a statistically significant positive difference between the groups.

## 3. Zero-Result Search Rate

| Group | Total Searches | Zero-Result Searches | Rate |
|---|---:|---:|---:|
| Control | 9,986 | 615 | 6.16% |
| Treatment | 10,162 | 579 | 5.70% |

Treatment recorded a lower zero-result search rate by 0.46 percentage points.

This is a positive directional observation. Further statistical testing would be required to establish whether the difference is statistically significant.

## 4. Product Unavailability

| Group | Assigned Users | Users With Unavailability Events | Rate |
|---|---:|---:|---:|
| Control | 4,000 | 312 | 7.80% |
| Treatment | 4,000 | 313 | 7.82% |

The observed difference is negligible.

This metric represents the proportion of users with at least one recorded product-unavailability event. It is a proxy indicator and does not directly measure inventory availability.

## 5. Search Latency

Search latency could not be evaluated because the generated dataset does not contain a search latency field.

For a real experiment, the tracking implementation should capture search response time in milliseconds.

Recommended measurements:

- Median search latency.
- 95th percentile search latency.
- Latency comparison between Control and Treatment.

Search performance should be monitored as a guardrail before recommending a production rollout.

## 6. Overall Findings

The simulated Treatment group demonstrated:

1. A positive add-to-cart uplift of 4.60 percentage points.
2. A 95% confidence interval entirely above zero.
3. A lower observed zero-result search rate.
4. Nearly identical product-unavailability event rates.
5. An unresolved search-latency measurement gap.

## 7. Product Recommendation

The simulated results support further evaluation of the improved search-ranking concept.

Before a real production rollout, the product team should:

- Validate the findings using authorized real experiment data.
- Instrument search latency.
- Monitor PIN-code-level product availability.
- Investigate zero-result searches and search relevance.
- Confirm that the improvement persists across relevant customer segments.

A full production rollout should not be recommended solely on the basis of this simulated analysis.

## 8. Data Limitation

All findings in this report are generated from synthetic experiment data created for an educational portfolio project. They must not be presented as actual JioMart business performance or customer outcomes.