# Day 3 — Dataset Selection & Data Understanding

## 1. Selected Dataset

**Dataset:** Retailrocket E-commerce Dataset

**Source:** https://www.kaggle.com/datasets/retailrocket/ecommerce-dataset

**Original data source:** Retail Rocket

## 2. Dataset Overview

The dataset contains anonymized user interactions from an e-commerce website.

The main event types include:

- View
- Add to cart
- Transaction

The dataset also provides product properties and category information.

## 3. Important Data Fields

| Field | Description |
|---|---|
| timestamp | Time of the event |
| visitorid | Anonymous visitor identifier |
| itemid | Product identifier |
| event | Type of user interaction |
| transactionid | Transaction identifier, where available |

## 4. Dataset Suitability

The dataset is suitable for:

- Product interaction analysis
- Customer behavior analysis
- Conversion funnel analysis
- SQL aggregation and reporting
- Data cleaning and exploratory analysis

## 5. Dataset Limitations

The dataset does not provide confirmed search events or randomized experiment-group assignments.

Therefore, it cannot independently support the proposed Search & Discovery A/B test.

## 6. Project Data Strategy

This project will use two clearly separated data sources:

1. Public Retailrocket data for real-world e-commerce behavior analysis.
2. Simulated experiment data for the Search & Discovery A/B testing analysis.

Simulated results will not be presented as actual JioMart business results.

## 7. Project Status

Dataset selection and initial data understanding.

**Selected dataset:** Retailrocket E-commerce Dataset.

**Experiment direction:** Product Search & Discovery Optimization through A/B Testing.