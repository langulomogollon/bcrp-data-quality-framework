# 🏦 BCRP Data Quality Framework  
## 📊 Macroeconomic Expectations Survey Monitoring System

---

## 📌 Project Overview

This project implements a **Data Quality Framework inspired by central bank governance practices**, applied to macroeconomic expectations data.

It simulates a real-world **central bank data quality environment**.

---

## 🎯 Objective

- Evaluate data quality of economic expectations
- Detect missing values and inconsistencies
- Build a Data Quality Score
- Apply governance rules similar to a central bank

---

## 📂 Dataset

| Variable | Description |
|----------|-------------|
| date_of_survey | Survey date |
| category | Economic category |
| subcategory | Type of agent |
| expectation | Inflation expectation (%) |

---

## 🧱 Data Structure

| date_of_survey | category | subcategory | expectation |
|----------------|----------|--------------|-------------|
| 1999-07-31 | economic | financial_system | 5.50 |

---

## 📊 Data Quality Score

DQ Score =
(Completeness * 0.30)
+ (Validity * 0.30)
+ (Consistency * 0.20)
+ (Uniqueness * 0.20)
