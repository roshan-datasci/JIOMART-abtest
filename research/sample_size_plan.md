# Sample Size & Statistical Power

## 1. Objective

Estimate the number of eligible users required for the proposed Product Search & Discovery A/B experiment.

## 2. Why Sample Size Matters

A sufficiently large sample helps distinguish a genuine difference between Control and Treatment from random variation.

The sample size must be determined before evaluating experiment results.

## 3. Planning Assumptions

These values are illustrative and are not actual JioMart performance data.

| Parameter | Assumption |
|---|---:|
| Baseline add-to-cart rate | 25% |
| Target treatment rate | 28% |
| Minimum Detectable Effect (absolute) | 3 percentage points |
| Relative improvement | 12% |
| Significance level (alpha) | 5% |
| Statistical power | 80% |
| Allocation | 50% / 50% |
| Statistical test | Two-sided test of independent proportions |

## 4. Important Concepts

### Baseline Conversion Rate
The expected add-to-cart rate under the existing search experience.

### Minimum Detectable Effect (MDE)
The smallest improvement the experiment is designed to detect.

### Significance Level
A 5% significance level is the selected threshold for controlling the Type I error rate under the null hypothesis.

### Statistical Power
An 80% power means the experiment has an 80% probability of detecting the specified effect if that effect truly exists, under the planning assumptions.

## 5. Preliminary Sample Size Estimate

Using a two-sided comparison of two independent proportions:

- Control rate: 25%
- Treatment rate: 28%
- Alpha: 0.05
- Power: 0.80

Approximate sample size:

- Control: 3,397 users
- Treatment: 3,397 users
- Total: 6,794 users

This is a preliminary estimate using a normal approximation. The final result should be verified using a statistical power calculation.

## 6. Important Limitations

- The baseline rate is an illustrative assumption, not an observed JioMart metric.
- The final sample size may change when a suitable baseline is available.
- The calculation assumes independent user-level observations and a 50/50 allocation.
- Eligibility, missing events, repeated users and data quality must be considered.
- The experiment duration will depend on eligible traffic volume and other operational considerations.

## 7. Current Status

Initial sample-size planning assumptions and preliminary estimate documented.

A final sample-size calculation and experiment duration recommendation remain pending validation of the baseline rate and data availability.

## 8. Project Disclaimer

This is an independent educational case study. No actual JioMart internal experiment or customer data is being used.