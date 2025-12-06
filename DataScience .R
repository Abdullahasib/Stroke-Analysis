# Setup and Libraries
library(dplyr)
library(readr)
library(tidyr)
library(ggplot2)
library(corrplot)

# Load Data & Initial Conversion

df <- read_csv("/Users/hello/Desktop/healthcare-dataset-stroke-data.csv")

# 1. SUMMARY, STRUCTURE, HEAD, DIMENSION
print("--- Dimension ---")
dim(df)


print("--- Structure ---")


str(df)

print("--- Head (First 5 rows) ---")
head(df)

print("--- Summary Statistics ---")


summary(df)
# 2. ANALYSIS OF MISSING VALUES

print("--- Missing Values Count per Column ---")


missing_vals <- colSums(is.na(df))
print(missing_vals)

# 3. IMPUTE MISSING VALUES

get_mode <- function(v) {
  uniqv <- unique(na.omit(v))
  uniqv[which.max(tabulate(match(v, uniqv)))]
}



df_imputed <- df %>%
  mutate(across(where(is.numeric), ~ ifelse(is.na(.), median(., na.rm = TRUE), .))) %>%
  mutate(across(where(is.character), ~ ifelse(is.na(.), get_mode(.), .)))

print("--- Check for Missing Values after Imputation ---")

print(colSums(is.na(df_imputed)))

# 4. DATA CLEANING: DUPLICATES & OUTLIERS


initial_rows <- nrow(df_imputed)

df_clean <- df_imputed %>% distinct()
print(paste("Rows removed (Duplicates):", initial_rows - nrow(df_clean)))



remove_outliers <- function(data, col_name) {
  Q1 <- quantile(data[[col_name]], 0.25)
  Q3 <- quantile(data[[col_name]], 0.75)
  IQR <- Q3 - Q1
  
  lower_bound <- Q1 - 1.5 * IQR
  upper_bound <- Q3 + 1.5 * IQR
  
  data %>% filter(data[[col_name]] >= lower_bound & data[[col_name]] <= upper_bound)
}


numeric_cols <- names(select(df_clean, where(is.numeric)))


for(col in numeric_cols) {
  df_clean <- remove_outliers(df_clean, col)
}

print(paste("Rows remaining after Outlier Removal:", nrow(df_clean)))

# 5. CONVERT CATEGORICAL TO NUMERIC

df_numeric <- df_clean %>%
  mutate(across(where(is.character), ~ as.numeric(as.factor(.))))

print("--- Data Structure after Numeric Conversion ---")
str(df_numeric)

# 6. EXPLORATORY DATA ANALYSIS (EDA)

df_numeric_clean <- df_numeric %>%
  select(where(~ var(., na.rm = TRUE) > 0))

print(paste("Columns removed due to zero variance:", 
            ncol(df_numeric) - ncol(df_numeric_clean)))

# B. Skewness Calculation (on cleaned data)
calc_skewness <- function(x) {
  n <- length(x)
  m <- mean(x)
  s <- sd(x)
  # Prevent division by zero
  if (s == 0) return(NA)
  skew <- (sum((x - m)^3) / n) / s^3
  return(skew)
}
print("--- Skewness of Numeric Columns ---")


skew_vals <- df_numeric_clean %>%
  summarise(across(everything(), calc_skewness))
print(skew_vals)

# C. VISUALIZATIONS


M <- cor(df_numeric_clean, use = "complete.obs")

if(any(is.na(M))) {
  
  M[is.na(M)] <- 0
}

corrplot(M, method = "color", type = "upper", order = "hclust", 
         addCoef.col = "black", tl.col = "black", 
         title = "Correlation Heatmap", mar=c(0,0,2,0),
         # Reduce text size if there are many overlaps
         tl.cex = 0.8, number.cex = 0.7)

# 2. Histogram (Distribution of a Key Numeric Variable)

target_num_col <- names(select(df_clean, where(is.numeric)))[2] 

ggplot(df_clean, aes_string(x = target_num_col)) +
  geom_histogram(aes(y = ..density..), bins = 30, fill = "#69b3a2", color = "#e9ecef") +
  geom_density(alpha = 0.2, fill = "#FF6666") +
  labs(title = paste("Distribution & Pattern of", target_num_col), 
       subtitle = "Histogram with Density Curve overlay") +
  theme_classic()

# 3. Barplot (For Categorical Data)

cat_col <- names(select(df, where(is.character)))[1] # Selecting first categorical col from original

if(!is.na(cat_col)) {
  ggplot(df, aes_string(x = cat_col)) +
    geom_bar(fill = "steelblue") +
    geom_text(stat='count', aes(label=..count..), vjust=-0.5) +
    labs(title = paste("Count Plot of", cat_col)) +
    theme_minimal()
}

# 4. Scatter Plot (Relationship between two numeric variables)

num_cols <- names(select(df_clean, where(is.numeric)))

if(length(num_cols) >= 2) {
  ggplot(df_clean, aes_string(x = num_cols[2], y = num_cols[3])) +
    geom_point(alpha = 0.6, color = "darkblue") +
    geom_smooth(method = "lm", color = "red") +
    labs(title = paste("Relationship between", num_cols[2], "and", num_cols[3])) +
    theme_bw()
  
  # 7. ADDITIONAL ADVANCED VISUALIZATIONS
  
  plot_data <- df_clean 
  # If 'stroke' exists, make it a factor for plotting
  if("stroke" %in% names(plot_data)){
    plot_data$stroke <- as.factor(plot_data$stroke)
  }
  
  
  if("age" %in% names(plot_data) && "stroke" %in% names(plot_data)){
    print("--- Generating Boxplot: Age vs Stroke ---")
    p5 <- ggplot(plot_data, aes(x = stroke, y = age, fill = stroke)) +
      geom_boxplot(alpha = 0.7) +
      labs(title = "Boxplot of Age by Stroke Status", 
           subtitle = "Do older people have more strokes?",
           x = "Stroke (0=No, 1=Yes)", y = "Age") +
      theme_minimal() +
      scale_fill_brewer(palette = "Pastel1")
    print(p5)
  }

  
 
  if("smoking_status" %in% names(df_imputed) && "stroke" %in% names(df_imputed)){
    print("--- Generating Stacked Bar: Smoking vs Stroke ---")
    
    # Create a temporary df for plotting with factorized stroke
    temp_df <- df_imputed
    temp_df$stroke <- as.factor(temp_df$stroke)
    
    p7 <- ggplot(temp_df, aes(x = smoking_status, fill = stroke)) +
      geom_bar(position = "fill") + # "fill" converts counts to percentages (0 to 1)
      labs(title = "Proportion of Stroke Cases by Smoking Status",
           subtitle = "Normalized Stacked Bar Chart",
           x = "Smoking Status", y = "Proportion") +
      scale_y_continuous(labels = scales::percent) +
      theme_minimal() +
      scale_fill_manual(values = c("#69b3a2", "#e76f51"))
    print(p7)
  }
  
  # 8. Faceted Scatter Plot: Age vs BMI separated by Hypertension
 
  plot_data$bmi <- as.numeric(as.character(plot_data$bmi))
  
  
  
  # 3. Generate the Plot
  if(all(c("age", "bmi", "hypertension", "stroke") %in% names(plot_data))){
    print("--- Generating Facet Grid: Age vs BMI by Hypertension ---")
    
    p8 <- ggplot(plot_data, aes(x = age, y = bmi, color = as.factor(stroke))) +
      geom_point(alpha = 0.6) +
      facet_wrap(~hypertension, labeller = label_both) +
      
      
      labs(title = "Age vs BMI Relationship",
           subtitle = "Faceted by Hypertension (0=No, 1=Yes)",
           x = "Age", 
           y = "BMI (Body Mass Index)",
           color = "Stroke Status") +
      
      theme_bw()
    
    print(p8)
  }
  
  # 1. PRE-PROCESSING (Crucial for this specific dataset)
  
  df_clean <- df_clean %>%
    mutate(bmi = as.numeric(as.character(bmi)))
  
  # 2. DEFINING THE FUNCTION
 
  plot_skewness <- function(data, column, title, color_fill) {
    
    # Calculate Mean and Median (ignoring NAs)
    val_mean <- mean(data[[column]], na.rm = TRUE)
    val_median <- median(data[[column]], na.rm = TRUE)
    
    ggplot(data, aes(x = .data[[column]])) +
      
      # Histogram
      geom_histogram(fill = color_fill, color = "white", bins = 30) +
      
      # Vertical Lines
      geom_vline(aes(xintercept = val_mean, color = "Mean"), linewidth = 1.2) +
      geom_vline(aes(xintercept = val_median, color = "Median"), linetype = "dashed", linewidth = 1.2) +
      
      # Custom Legend
      scale_color_manual(name = "Statistics", 
                         values = c("Mean" = "red", "Median" = "blue")) +
      
      # Labels
      labs(title = title, x = column, y = "Frequency") +
      theme_minimal()
  }
 
  # 3. GENERATING THE PLOTS

  p1 <- plot_skewness(df_clean, "age", "Skewness: Age Distribution", "lightblue")
  print(p1)
  
  p2 <- plot_skewness(df_clean, "avg_glucose_level", "Skewness: Glucose Level", "lightgreen")
  print(p2)
  
  p3 <- plot_skewness(df_clean, "bmi", "Skewness: BMI", "#ffcccc")
  print(p3)
  
  # 9. Density Plot: Distribution of Glucose for Stroke vs Non-Stroke
  
  if("avg_glucose_level" %in% names(plot_data) && "stroke" %in% names(plot_data)){
    print("--- Generating Density Plot: Glucose Distribution ---")
    p9 <- ggplot(plot_data, aes(x = avg_glucose_level, fill = stroke)) +
      geom_density(alpha = 0.5) +
      labs(title = "Density Distribution of Glucose Level",
           x = "Avg Glucose Level", y = "Density") +
      theme_minimal()
    print(p9)
  }
}

