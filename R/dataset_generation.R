# FILE 1: Generate demonstration water-quality data
# NOTE: These are synthetic values, not real laboratory measurements.

packages <- c("ggplot2", "dplyr", "corrplot", "caret",
              "shiny", "DT", "plotly")
for (pkg in packages) {
  if (!requireNamespace(pkg, quietly = TRUE)) install.packages(pkg)
}

set.seed(123)
n <- 200

water_data <- data.frame(
  Sample_ID = 1:n,
  Temperature = round(runif(n, 20, 35), 2),
  pH = round(runif(n, 6, 9), 2),
  Dissolved_Oxygen = round(runif(n, 4, 10), 2),
  Turbidity = round(runif(n, 1, 10), 2),
  Conductivity = round(runif(n, 200, 1000), 2),
  Nitrate = round(runif(n, 1, 40), 2)
)

# Illustrative component scores; not an official WQI formula.
water_data$Temperature_Score <-
  pmin(abs(water_data$Temperature - 20) / 20 * 100, 100)
water_data$pH_Score <-
  pmin(abs(water_data$pH - 7) / 3.5 * 100, 100)
water_data$DO_Score <-
  pmin((14 - water_data$Dissolved_Oxygen) / 14 * 100, 100)
water_data$Turbidity_Score <-
  pmin(water_data$Turbidity / 10 * 100, 100)
water_data$Conductivity_Score <-
  pmin(water_data$Conductivity / 2000 * 100, 100)
water_data$Nitrate_Score <-
  pmin(water_data$Nitrate / 50 * 100, 100)

water_data$WQI <-
  0.10 * water_data$Temperature_Score +
  0.20 * water_data$pH_Score +
  0.20 * water_data$DO_Score +
  0.15 * water_data$Turbidity_Score +
  0.15 * water_data$Conductivity_Score +
  0.20 * water_data$Nitrate_Score

write.csv(water_data, "water_quality_dataset.csv", row.names = FALSE)
cat("Dataset created successfully!\\n")
print(head(water_data))
print(summary(water_data))
