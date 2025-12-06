# 🏥 Stroke Prediction Analysis — Exploratory Data Analysis (EDA)

A complete Exploratory Data Analysis (EDA) and Data Cleaning pipeline on the **Healthcare Stroke Dataset**, focused on identifying risk factors and preparing the dataset for machine learning classification tasks.  
This project investigates how demographic, lifestyle, and clinical variables contribute to stroke likelihood.

---

## 🎓 Course Information

**Institution:** American International University-Bangladesh (AIUB)  
**Department:** Computer Science  
**Faculty:** Faculty of Science & Technology (FST)  
**Supervisor:** *Dr. Ashraf Uddin*

---

## 👥 Team Members

| SL# | Student Name            | Student ID  |
|:---:|--------------------------|-------------|
| 1   | **Md. Abdulla Al Hasib** | 22-47986-2 |
| 2   | Samira Islam             | 22-48004-2 |
| 3   | Israt Ara Oishe          | 22-48165-2 |

---

## 📌 Project Overview

This project performs a **comprehensive Exploratory Data Analysis (EDA)** on the *Stroke Prediction Dataset*.  
The goal is to:

- Clean and preprocess real-world healthcare data  
- Handle missing values, outliers, and inconsistent data types  
- Transform categorical features for modeling  
- Visualize key variables that influence stroke risk  
- Identify meaningful risk patterns across age, BMI, glucose levels, and lifestyle habits  

The final cleaned dataset becomes suitable for training binary classification models (e.g., Logistic Regression, Random Forest, XGBoost, etc.).

---

## 📂 Dataset Details

**Source:** Kaggle — *Stroke Prediction Dataset*  
**Link:** https://www.kaggle.com/datasets/fedesoriano/stroke-prediction-dataset  
**Samples:** 5,110 patient records  
**Features:** 12 columns (1 target variable + 11 predictors)  
**Target Variable:** `stroke`  
- `0` → No Stroke  
- `1` → Stroke  

### 🔑 Feature Categories

| Category        | Features |
|----------------|----------|
| **Demographic** | gender, age, ever_married, work_type, Residence_type |
| **Physiological** | hypertension, heart_disease, avg_glucose_level, bmi |
| **Lifestyle** | smoking_status |
| **Identifier (Dropped)** | id |

---

## 🧹 Data Cleaning & Preprocessing Steps

✔ Converted incorrect data types (e.g., `"N/A"` in BMI column)  
✔ Applied **median imputation** for numerical missing values  
✔ Applied **mode imputation** for categorical missing values  
✔ Removed duplicates  
✔ Performed **IQR-based outlier detection**  
✔ Reduced dataset from **5,110 → 3,875 rows**  
✔ Encoded categorical columns using factor → numeric transformation  
✔ Calculated skewness for distribution analysis  

---

## 📊 Visual Exploratory Analysis

This project includes a full set of visualizations such as:

- 🔥 **Correlation Heatmap**
- 📈 **Age Distribution**
- 🍩 **Smoking Status vs Stroke (Stacked % Bar Chart)**
- 📦 **Boxplot: Age vs Stroke**
- 🔍 **Skewness Plots (Age, BMI, Glucose)**
- 🩺 **Age vs BMI Scatter (Faceted by Hypertension)**  
- 🧪 **Density Plot: Glucose Level by Stroke Status**

These plots reveal important trends, especially the influence of:

- **Age** (older individuals more stroke-prone)  
- **BMI** (midlife obesity peak)  
- **Glucose levels** (diabetic tail with high risk)  
- **Smoking history** (age-confounded behavior)

---

## 🛠 Tech Stack & Requirements

This project uses **R** and several popular data science libraries.

### 📦 Install All Required Packages

```r
install.packages("dplyr")      # Data Manipulation
install.packages("readr")      # Data Loading
install.packages("tidyr")      # Data Cleaning
install.packages("ggplot2")    # Data Visualization
install.packages("corrplot")   # Correlation Heatmaps
install.packages("scales")     # Percentage Scales for Plots
