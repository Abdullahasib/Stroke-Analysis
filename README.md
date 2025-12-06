# Stroke Prediction Analysis - Exploratory Data Analysis (EDA)

## 📌 Project Overview
This project performs a comprehensive **Exploratory Data Analysis (EDA)** and data cleaning process on the **Healthcare Stroke Dataset**. The primary objective is to prepare the data for binary classification tasks—specifically, predicting whether a patient is likely to suffer a stroke based on various health and lifestyle parameters.

The analysis identifies key risk factors such as age, BMI, and glucose levels, and addresses data quality issues like missing values and outliers.

## 🎓 Course Information
* **Institution:** American International University-Bangladesh (AIUB)
* **Department:** Computer Science (Faculty of Science & Technology)
* **Supervisor:** Dr. Ashraf Uddin

### 👥 Team Members
| SL# | Student Name | Student ID |
|:---:|:---|:---|
| 1. | **Md. Abdulla Al Hasib** | 22-47986-2 |
| 2. | Samira Islam | 22-48004-2 |
| 3. | Israt Ara Oishe | 22-48165-2 |

---

## 📂 Dataset
* **Source:** [Kaggle - Stroke Prediction Dataset](https://www.kaggle.com/datasets/fedesoriano/stroke-prediction-dataset)
* **Dimensions:** 5,110 Observations, 12 Variables.
* **Target Variable:** `stroke` (0 = No, 1 = Yes).

### Key Variables
* **Demographic:** `gender`, `age`, `ever_married`, `work_type`, `Residence_type`.
* **Physiological:** `hypertension`, `heart_disease`, `avg_glucose_level`, `bmi`.
* **Lifestyle:** `smoking_status`.

---

## 🛠️ Tech Stack & Prerequisites
The analysis is performed using **R**. Ensure you have the following libraries installed:

```r
install.packages("dplyr")     # Data manipulation
install.packages("readr")     # Data loading
install.packages("tidyr")     # Data cleaning
install.packages("ggplot2")   # Visualization
install.packages("corrplot")  # Correlation heatmaps
