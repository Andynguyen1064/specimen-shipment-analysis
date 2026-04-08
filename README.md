# Specimen Shipment Integrity & Exception Risk Analysis

## Dashboard
<img width="1873" height="880" alt="Specimen Shipment Analysis png" src="https://github.com/user-attachments/assets/f7e8f17f-10c3-428e-88c5-484a155c6ede" />


## Overview
This project analyzes specimen shipment data to identify where shipment integrity risk is most likely to occur and which exception types drive the greatest delay and cost impact. Using SQL for data cleaning and analysis and Tableau for dashboarding, the project highlights operational hotspots across shipment stages, disruption types, and entities.

## Business Problem
Time-sensitive specimen shipments are vulnerable to delays, disruption events, and handling issues that can affect shipment integrity and operational performance. The goal of this project was to identify the conditions and operational combinations associated with the highest shipment risk.

## Objectives
- Evaluate average delay across shipment stages
- Compare delivered vs. in-transit shipment counts
- Identify risk factors associated with the highest delays
- Analyze disruption types with the greatest delay and cost impact
- Highlight the highest-risk stage and entity disruption combinations
- Build a one-page dashboard to support exception visibility and decision-making

## Tools Used
- MySQL
- MySQL Workbench
- Tableau
- CSV

## Dataset
The dataset contains 1,000 shipment records with fields including:
- transaction_id
- stage
- entity
- event_timestamp
- delivery_status
- risk_factor
- disruption_type
- delay_time
- cost
- temperature
- humidity

## Key Insights
- Retail and Warehouse stages showed the highest average delays across the shipment process
- Equipment Failure had the highest average delay among broad risk factors
- Weather disruptions showed the highest average delay and cost impact
- Warehouse + Equipment Failure was the highest-delay stage/disruption combination
- Supplier A + Equipment Failure was the highest-delay entity/disruption combination
- Delivery completion rate was 51.8%, with 518 delivered shipments and 482 in-transit shipments

