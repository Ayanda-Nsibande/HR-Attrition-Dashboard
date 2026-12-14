![HR Attrition Dashboard](HR_Attrition_Dashboard.png)
# HR Analytics Dashboard - High Risk Analysis

## Project Overview

This project is an interactive HR Analytics Dashboard built to analyze employee attrition and identify key drivers of turnover. It combines descriptive statistics with predictive analytics to flag current employees who are at a high risk of leaving the company.

The dashboard analyzes a dataset of 1,470 employees, utilizing a predictive Logistic Regression model to evaluate risk probabilities. This allows HR to move from reactive to proactive retention.

## Objectives

1. Reduce turnover costs by predicting at-risk employees
2. Identify if Overtime, Low Job Satisfaction and Low Monthly Income are significant predictors of attrition
3. Provide a real-time risk score for each active employee

## Methodology

- **Data Cleaning:** SQL to check nulls, duplicates, data integrity
- **Exploratory Data Analysis:** R to check distribution of Attrition by Overtime, Job Satisfaction. Found Overtime=Yes ~30% attrition vs 15% No
- **Statistical Modelling:** SAS and R - Logistic Regression
- **Prediction & Risk Scoring:** Power BI to import predicted probabilities and apply threshold

## Tech Stack & Tools Used

- **Data Extraction:** SQL - queries for filtering, JOINs, GROUP BY to aggregate employee records and calculate attrition rates by department
- **Business Intelligence:** Power BI - Dashboard design & DAX measures, KPI cards (High Risk Count, Total Tested, Avg Satisfaction)
- **Data Modeling:** R (Logistic Regression for predictive modeling, threshold >0.5) & SAS (PROC LOGISTIC with ROC, lack-of-fit test)
- **Data Preparation:** Power Query (null handling, data types) and SQL (train-test split 80/20 - 1,176 train, 294 test)

## Key Insights & Business Value

1. **Predictive Risk Identification:** Logistic regression (threshold >0.5) tested 294 employees (20% test set) and flagged 4 specific individuals as 'High Risk' (IDs: 1269, 1077, 1427, 1382) with probabilities 52%-57%. Allows HR to do proactive stay interviews instead of reacting after resigning.

2. **Attrition by Job Satisfaction:** By filtering for actual leavers, highest raw volume of departures occurs among employees with Job Satisfaction level 3, closely followed by level 1.

3. **Impact of Overtime:** Strong correlation between overtime and attrition. Proportion leaving who work overtime is significantly higher than those who do not, highlighting major burnout risk.

4. **Demographics & Travel:** Workforce predominantly male (56%), most fall into 'Travel Rarely' category (1,041 employees). Avg Job Satisfaction 2.73/5.00 - systemic disengagement signal.

## Dashboard Components

- 📈 **High Risk Watchlist:** Table detailing Employee IDs, Predicted Leave status, and exact probability scores for flagged individuals.
- 📊 **Attrition Breakdowns:** Visualizations comparing attrition against Job Satisfaction, Business Travel frequency, Overtime, and Marital Status.
- 🎯 **KPI Cards:** High Risk Count (4), Total Employees Tested (294), Avg Job Satisfaction
