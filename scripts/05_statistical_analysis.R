# ============================================================
# Project: Bike Sharing Data Analysis
# Part 5 : Statistical Analysis
# ============================================================

library(tidyverse)

# Import dataset
bike <- read.csv("data/day.csv")


# ------------------------------------------------------------
# 1. Correlation Analysis
# ------------------------------------------------------------

correlation <- cor(
  bike$temp,
  bike$cnt,
  method = "pearson"
)

print("Correlation between temperature and bike rentals:")
print(correlation)


# ------------------------------------------------------------
# 2. Correlation Test
# ------------------------------------------------------------

correlation_test <- cor.test(
  bike$temp,
  bike$cnt,
  method = "pearson"
)

print(correlation_test)


# ------------------------------------------------------------
# 3. Simple Linear Regression
# ------------------------------------------------------------

model <- lm(
  cnt ~ temp,
  data = bike
)

print(summary(model))


# ------------------------------------------------------------
# 4. R-squared
# ------------------------------------------------------------

r_squared <- summary(model)$r.squared

print("R-squared:")
print(r_squared)