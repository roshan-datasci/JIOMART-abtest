# Experiment QA Checklist

## 1. Assignment Integrity

- [ ] Each eligible user receives an experiment assignment.
- [ ] Each user belongs to only one experiment group.
- [ ] Users remain in their assigned group throughout the experiment.
- [ ] Control and Treatment allocation is approximately 50/50.
- [ ] Assignment occurs before exposure to the experimental search experience.

## 2. Search Experience Integrity

- [ ] Control users receive the existing search ranking.
- [ ] Treatment users receive the proposed improved search ranking.
- [ ] Search filters and other unrelated features remain consistent.
- [ ] Search results are correctly associated with the user's experiment group.
- [ ] Search-result events are recorded correctly.

## 3. JioMart-Specific Checks

- [ ] Delivery PIN code is captured where available.
- [ ] Product availability is associated with the relevant delivery location.
- [ ] Unavailable products are identified correctly.
- [ ] Search results do not contain invalid or duplicate product records.
- [ ] Grocery and household product categories are consistently classified.

## 4. Event Tracking Integrity

- [ ] Search events have valid user IDs and timestamps.
- [ ] Product clicks can be linked to relevant search activity.
- [ ] Add-to-cart events can be linked to the correct user.
- [ ] Purchase events contain valid order identifiers.
- [ ] Duplicate events are identified.
- [ ] Missing values are documented.

## 5. Metric Validation

- [ ] Primary metric uses eligible search users as its denominator.
- [ ] Each user is counted only once for the primary conversion calculation.
- [ ] Secondary metrics follow consistent definitions.
- [ ] Guardrail metrics are calculated consistently across groups.
- [ ] The measurement window is defined before analysis.

## 6. Final Experiment Readiness

The experiment should not be considered ready for analysis until assignment, event tracking, metric definitions and data consistency have been reviewed.

Any unresolved data-quality issue should be documented before drawing conclusions.