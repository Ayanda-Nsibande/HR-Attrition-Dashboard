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


**Predictive Risk Identification (Power BI & Logistic Regression)**

• Evaluating the 294 test-set employees (20% test split) with Logistic Regression (threshold > 0.50) flagged 4 high-risk individuals (Employee IDs: 1269, 1077, 1427, 1382) with leave probabilities between 52% and 57%.
• Enables HR to conduct proactive stay interviews before employees resign.

**Impact of Overtime — Strongest Driver (SAS & R)**

• Overall baseline attrition is 16.12% (237 of 1,470 employees).
• SAS Chi-Square testing confirmed a highly significant link between overtime and turnover (χ² = 89.04, p < 0.0001, Cramer's V = 0.2461): employees working overtime leave at 30.53%, nearly 3x higher than non-overtime staff (10.44%), highlighting a major burnout risk.

**Attrition by Job Satisfaction**

• By Attrition Rate (SAS PROC FREQ, χ² = 17.51, p = 0.0006): Employees at the lowest satisfaction tier (Level 1) had the highest turnover rate at 22.84%, more than double Level 4 (11.33%).
• By Raw Volume (Power BI): Filtering strictly for actual leavers (n = 237), the highest raw headcount of departures occurred in Level 3 (73 leavers), closely followed by Level 1 (66 leavers).
• Overall Engagement: Average job satisfaction across the workforce is 2.73 / 4.00, signaling broad disengagement risk.

**Demographics, Travel & Department Breakdowns (SAS & Power BI)**

• Workforce Demographics: The workforce is predominantly male (56%), with single employees experiencing significantly higher turnover (25.53%) than married (12.48%) or divorced (10.09%) staff (χ² = 46.16, p < 0.0001).
• Business Travel (χ² = 24.18, p < 0.0001): Most employees fall into the Travel Rarely category (1,043 employees; 14.96% attrition), while Frequent Travellers leave at 24.91%—more than 3x the rate of non-travellers (8.00%).
• Department (χ² = 10.80, p = 0.0045): Sales recorded the highest attrition rate (20.63%), followed by HR (19.05%) and R&D (13.84%).




## Dashboard Components

- 📈 **High Risk Watchlist:** Table detailing Employee IDs, Predicted Leave status, and exact probability scores for flagged individuals.
- 📊 **Attrition Breakdowns:** Visualizations comparing attrition against Job Satisfaction, Business Travel frequency, Overtime, and Marital Status.
- 🎯 **KPI Cards:** High Risk Count (4), Total Employees Tested (294), Avg Job Satisfaction
