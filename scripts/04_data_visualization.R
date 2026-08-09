# ============================================================
# Project: Bike Sharing Data Analysis
# Part 4 : Data Visualization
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

bike$year <- factor(
  bike$yr,
  levels = c(0, 1),
  labels = c("2011", "2012")
)


# ------------------------------------------------------------
# 3. Create output folder
# ------------------------------------------------------------

dir.create(
  "output",
  showWarnings = FALSE
)


# ------------------------------------------------------------
# 4. Visualization 1
# Daily rental trend
# ------------------------------------------------------------

p1 <- ggplot(
  bike,
  aes(x = dteday, y = cnt)
) +
  geom_line() +
  labs(
    title = "Daily Bike Rental Trend",
    subtitle = "Bike-sharing demand from 2011 to 2012",
    x = "Date",
    y = "Number of Rentals"
  ) +
  theme_minimal()

print(p1)

ggsave(
  "output/01_daily_rental_trend.png",
  plot = p1,
  width = 9,
  height = 5,
  dpi = 300
)


# ------------------------------------------------------------
# 5. Visualization 2
# Average rental by season
# ------------------------------------------------------------

season_summary <- bike %>%
  group_by(season) %>%
  summarise(
    average_rentals = mean(cnt),
    .groups = "drop"
  )

p2 <- ggplot(
  season_summary,
  aes(
    x = season,
    y = average_rentals
  )
) +
  geom_col() +
  labs(
    title = "Average Bike Rentals by Season",
    x = "Season",
    y = "Average Daily Rentals"
  ) +
  theme_minimal()

print(p2)

ggsave(
  "output/02_rentals_by_season.png",
  plot = p2,
  width = 7,
  height = 5,
  dpi = 300
)


# ------------------------------------------------------------
# 6. Visualization 3
# Average rental by weather
# ------------------------------------------------------------

weather_summary <- bike %>%
  group_by(weathersit) %>%
  summarise(
    average_rentals = mean(cnt),
    .groups = "drop"
  )

p3 <- ggplot(
  weather_summary,
  aes(
    x = weathersit,
    y = average_rentals
  )
) +
  geom_col() +
  labs(
    title = "Average Bike Rentals by Weather Condition",
    x = "Weather Condition",
    y = "Average Daily Rentals"
  ) +
  theme_minimal()

print(p3)

ggsave(
  "output/03_rentals_by_weather.png",
  plot = p3,
  width = 8,
  height = 5,
  dpi = 300
)


# ------------------------------------------------------------
# 7. Visualization 4
# Temperature vs bike rental
# ------------------------------------------------------------

p4 <- ggplot(
  bike,
  aes(x = temp, y = cnt)
) +
  geom_point(alpha = 0.5) +
  geom_smooth(
    method = "lm",
    se = TRUE
  ) +
  labs(
    title = "Relationship Between Temperature and Bike Rentals",
    x = "Normalized Temperature",
    y = "Number of Rentals"
  ) +
  theme_minimal()

print(p4)

ggsave(
  "output/04_temperature_vs_rentals.png",
  plot = p4,
  width = 7,
  height = 5,
  dpi = 300
)