# ============================================================
# Project: Bike Sharing Data Analysis
# Part 3 : Exploratory Data Analysis
# ============================================================

library(tidyverse)

# ------------------------------------------------------------
# 1. Import dataset
# ------------------------------------------------------------

bike <- read.csv("data/day.csv")


# ------------------------------------------------------------
# 2. Data transformation
# ------------------------------------------------------------

bike$dteday <- as.Date(bike$dteday)

bike$season <- factor(
  bike$season,
  levels = c(1, 2, 3, 4),
  labels = c("Spring", "Summer", "Fall", "Winter")
)

bike$weathersit <- factor(
  bike$weathersit,
  levels = c(1, 2, 3, 4),
  labels = c(
    "Clear",
    "Mist/Cloudy",
    "Light Rain/Snow",
    "Heavy Rain/Snow"
  )
)

bike$workingday <- factor(
  bike$workingday,
  levels = c(0, 1),
  labels = c("Non-working Day", "Working Day")
)

bike$year <- factor(
  bike$yr,
  levels = c(0, 1),
  labels = c("2011", "2012")
)


# ------------------------------------------------------------
# 3. Overall descriptive statistics
# ------------------------------------------------------------

overall_summary <- bike %>%
  summarise(
    total_days = n(),
    mean_rentals = mean(cnt),
    median_rentals = median(cnt),
    min_rentals = min(cnt),
    max_rentals = max(cnt),
    sd_rentals = sd(cnt)
  )

print(overall_summary)


# ------------------------------------------------------------
# 4. Average rentals by season
# ------------------------------------------------------------

rentals_by_season <- bike %>%
  group_by(season) %>%
  summarise(
    number_of_days = n(),
    average_rentals = mean(cnt),
    median_rentals = median(cnt),
    total_rentals = sum(cnt),
    .groups = "drop"
  ) %>%
  arrange(desc(average_rentals))

print(rentals_by_season)


# ------------------------------------------------------------
# 5. Average rentals by weather condition
# ------------------------------------------------------------

rentals_by_weather <- bike %>%
  group_by(weathersit) %>%
  summarise(
    number_of_days = n(),
    average_rentals = mean(cnt),
    total_rentals = sum(cnt),
    .groups = "drop"
  ) %>%
  arrange(desc(average_rentals))

print(rentals_by_weather)


# ------------------------------------------------------------
# 6. Working day vs non-working day
# ------------------------------------------------------------

rentals_by_workingday <- bike %>%
  group_by(workingday) %>%
  summarise(
    number_of_days = n(),
    average_rentals = mean(cnt),
    median_rentals = median(cnt),
    .groups = "drop"
  )

print(rentals_by_workingday)


# ------------------------------------------------------------
# 7. Comparison between 2011 and 2012
# ------------------------------------------------------------

rentals_by_year <- bike %>%
  group_by(year) %>%
  summarise(
    number_of_days = n(),
    average_rentals = mean(cnt),
    total_rentals = sum(cnt),
    .groups = "drop"
  )

print(rentals_by_year)