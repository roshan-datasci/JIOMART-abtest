# Day 4 — Data Dictionary & Project Environment

## 1. Project Context

This project investigates product search and discovery optimization in the context of JioMart.

The proposed experiment compares an existing search experience (Control) with an improved search experience (Treatment).

This is an independent educational case study. It does not use internal JioMart customer data.

## 2. Proposed Event Data Structure

The following fields describe the data we would ideally need for the experiment.

| Field | Description | Example |
|---|---|---|
| user_id | Anonymous customer identifier | U001 |
| session_id | Shopping session identifier | S1001 |
| event_id | Unique event identifier | E5001 |
| event_name | Customer interaction | search |
| search_query | Search text entered | basmati rice |
| product_id | Product identifier | P101 |
| experiment_group | Experiment assignment | control |
| event_timestamp | Event occurrence time | 2026-12-07 10:30:00 |
| added_to_cart | Whether an item was added | 1 |
| purchased | Whether a purchase occurred | 0 |

These are proposed fields, not verified JioMart database columns.

## 3. Important Data Concepts

- User: An individual customer.
- Session: A period of customer activity.
- Event: An individual interaction with the platform.
- Transaction: A completed purchase.

A user can have multiple sessions, and each session can contain multiple events.

## 4. Data Requirements for the Experiment

We ideally need:

- User-level experiment assignment.
- Search activity and search eligibility.
- Product interactions after search.
- Add-to-cart activity.
- Purchase activity.
- Event timestamps.

These fields will help us define the experiment population and calculate the proposed metrics.

## 5. Data Strategy

The project will distinguish between:

1. JioMart public business and customer research.
2. Public e-commerce datasets used for behavioral analysis practice.
3. Clearly labelled simulated data used for A/B testing.

Public datasets will not be represented as JioMart customer data.

Simulated experiment results will not be presented as actual JioMart results.

## 6. Project Environment

The project will use:

- Python
- Pandas and NumPy
- SciPy
- Matplotlib and Seaborn
- Jupyter Notebook
- SQL
- Git and GitHub

## 7. Project Status

Data dictionary and project environment planning.

Selected experiment: Product Search & Discovery Optimization through A/B Testing.