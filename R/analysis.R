# FILE 2: Data analysis, charts, correlation and regression
# Run dataset_generation.R first.

packages <- c("ggplot2", "dplyr", "corrplot", "caret")
for (pkg in packages) {
  if (!requireNamespace(pkg, quietly = TRUE)) install.packages(pkg)
}
library(ggplot2)
library(dplyr)
library(corrplot)
library(caret)

# Import and inspect data
data <- read.csv("water_quality_dataset.csv")
str(data)
summary(data)
cat("Missing values:\\n")
print(colSums(is.na(data)))
cat("Duplicate sample IDs:", sum(duplicated(data$Sample_ID)), "\\n")

# Basic preprocessing
data <- na.omit(data)
data <- data[!duplicated(data$Sample_ID), ]

# Descriptive statistics
parameters <- c("Temperature", "pH", "Dissolved_Oxygen",
                "Turbidity", "Conductivity", "Nitrate", "WQI")
statistics <- data.frame(
  Parameter = parameters,
  Mean = sapply(data[parameters], mean),
  Median = sapply(data[parameters], median),
  SD = sapply(data[parameters], sd),
  Minimum = sapply(data[parameters], min),
  Maximum = sapply(data[parameters], max)
)
print(statistics)
write.csv(statistics, "descriptive_statistics.csv", row.names = FALSE)

# Graph 1: WQI distribution
print(
  ggplot(data, aes(x = WQI)) +
    geom_histogram(bins = 20, fill = "skyblue", color = "black") +
    labs(title = "Water Quality Index Distribution",
         x = "Illustrative WQI Score", y = "Frequency") +
    theme_minimal()
)

# Graph 2: pH distribution
print(
  ggplot(data, aes(x = pH)) +
    geom_histogram(bins = 20, fill = "lightgreen", color = "black") +
    labs(title = "pH Distribution", x = "pH", y = "Frequency") +
    theme_minimal()
)

# Graph 3: Dissolved oxygen by sample
print(
  ggplot(data, aes(x = Sample_ID, y = Dissolved_Oxygen)) +
    geom_line() + geom_point() +
    labs(title = "Dissolved Oxygen by Sample",
         x = "Sample ID", y = "Dissolved Oxygen (mg/L)") +
    theme_minimal()
)

# Graph 4: Turbidity by sample
print(
  ggplot(data, aes(x = Sample_ID, y = Turbidity)) +
    geom_point() +
    labs(title = "Turbidity by Sample",
         x = "Sample ID", y = "Turbidity (NTU)") +
    theme_minimal()
)

# Correlation matrix
numeric_data <- data[, c("Temperature", "pH", "Dissolved_Oxygen",
                         "Turbidity", "Conductivity", "Nitrate", "WQI")]
correlation_matrix <- cor(numeric_data, use = "complete.obs")
print(correlation_matrix)
corrplot(correlation_matrix, method = "color", type = "upper",
         addCoef.col = "black", tl.col = "black")

# Multiple linear regression
# WQI is calculated from the same predictors. This demonstrates
# regression workflow, not independent future-water-quality forecasting.
model_data <- data[, c("WQI", "Temperature", "pH",
                       "Dissolved_Oxygen", "Turbidity",
                       "Conductivity", "Nitrate")]
set.seed(123)
train_index <- createDataPartition(model_data$WQI,
                                   p = 0.80, list = FALSE)
train_data <- model_data[train_index, ]
test_data <- model_data[-train_index, ]

model <- lm(
  WQI ~ Temperature + pH + Dissolved_Oxygen +
    Turbidity + Conductivity + Nitrate,
  data = train_data
)
print(summary(model))

# Predictions and evaluation
predicted_wqi <- predict(model, newdata = test_data)
MAE <- mean(abs(test_data$WQI - predicted_wqi))
MSE <- mean((test_data$WQI - predicted_wqi)^2)
RMSE <- sqrt(MSE)
R2 <- 1 - sum((test_data$WQI - predicted_wqi)^2) /
  sum((test_data$WQI - mean(test_data$WQI))^2)

cat("MAE =", MAE, "\\n")
cat("MSE =", MSE, "\\n")
cat("RMSE =", RMSE, "\\n")
cat("Test R-squared =", R2, "\\n")

prediction_results <- data.frame(
  Actual_WQI = test_data$WQI,
  Predicted_WQI = predicted_wqi
)
write.csv(prediction_results, "prediction_results.csv", row.names = FALSE)

print(
  ggplot(prediction_results,
         aes(x = Actual_WQI, y = Predicted_WQI)) +
    geom_point(color = "blue") +
    geom_abline(intercept = 0, slope = 1, color = "red") +
    labs(title = "Actual vs Predicted WQI",
         x = "Actual WQI", y = "Predicted WQI") +
    theme_minimal()
)

# Predict a new example sample
new_sample <- data.frame(
  Temperature = 28, pH = 7.2, Dissolved_Oxygen = 8,
  Turbidity = 3, Conductivity = 500, Nitrate = 15
)
new_prediction <- predict(model, newdata = new_sample)
cat("Estimated illustrative WQI:", round(new_prediction, 2), "\\n")
