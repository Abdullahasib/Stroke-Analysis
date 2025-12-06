# 🏥 Stroke Prediction Analysis — Exploratory Data Analysis (EDA)

![R](https://img.shields.io/badge/Language-R-blue?style=flat-square)
![Dataset](https://img.shields.io/badge/Dataset-Kaggle-green?style=flat-square)
![Status](https://img.shields.io/badge/Project-Completed-success?style=flat-square)
![License](https://img.shields.io/badge/License-MIT-yellow?style=flat-square)
![Stars](https://img.shields.io/github/stars/your-username/your-repo-name?style=flat-square)
![Forks](https://img.shields.io/github/forks/your-username/your-repo-name?style=flat-square)

A complete Exploratory Data Analysis (EDA) and Data Cleaning pipeline on the **Healthcare Stroke Dataset**, focusing on identifying risk factors and preparing the dataset for machine learning models.

---

# 📑 Table of Contents
- [🎓 Course Information](#-course-information)
- [👥 Team Members](#-team-members)
- [📌 Project Overview](#-project-overview)
- [📂 Dataset Details](#-dataset-details)
- [🧹 Data Cleaning & Preprocessing](#-data-cleaning--preprocessing)
- [📊 Exploratory Visual Analysis](#-exploratory-visual-analysis)
- [🛠 Tech Stack & Requirements](#-tech-stack--requirements)
- [▶️ How to Run the Project](#️-how-to-run-the-project)
- [📁 Outputs Included](#-outputs-included)
- [🧠 Key Findings](#-key-findings)
- [📚 Reference](#-reference)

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

This project performs a **complete EDA workflow** on a stroke prediction dataset to:

- Clean and preprocess raw clinical data  
- Handle missing values & outliers  
- Transform categorical variables  
- Explore patterns using visual analytics  
- Identify key risk factors such as age, BMI, smoking habits, and glucose levels  

The final dataset becomes suitable for training **binary classification ML models**.

---

## 📂 Dataset Details

**Source:** Kaggle — Stroke Prediction Dataset  
**URL:** https://www.kaggle.com/datasets/fedesoriano/stroke-prediction-dataset  
**Samples:** 5,110  
**Features:** 12 (11 inputs + 1 output)

### 🔑 Feature Categories

| Category        | Features |
|----------------|----------|
| **Demographic** | gender, age, ever_married, work_type, Residence_type |
| **Physiological** | hypertension, heart_disease, avg_glucose_level, bmi |
| **Lifestyle** | smoking_status |
| **Identifier (Dropped)** | id |

---

## 🧹 Data Cleaning & Preprocessing

### ✔ Tasks Completed
- Converted invalid `"N/A"` text in BMI column  
- **Median Imputation** → numeric missing values  
- **Mode Imputation** → catego
