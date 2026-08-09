# ============================================================
# Project: Bike Sharing Data Analysis
# Part 2 : Data Cleaning and Transformation
# ============================================================

# Membaca dataset
bike <- read.csv("data/day.csv")

# ------------------------------------------------------------
# 1. Mengubah tipe data tanggal
# ------------------------------------------------------------

bike$dteday <- as.Date(bike$dteday)

# Cek hasil konversi
print(class(bike$dteday))


# ------------------------------------------------------------
# 2. Mengubah kode season menjadi kategori
# ------------------------------------------------------------

bike$season <- factor(
  bike$season,
  levels = c(1, 2, 3, 4),
  labels = c("Spring", "Summer", "Fall", "Winter")
)


# ------------------------------------------------------------
# 3. Mengubah kondisi cuaca menjadi kategori
# ------------------------------------------------------------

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


# ------------------------------------------------------------
# 4. Mengubah working day menjadi kategori
# ------------------------------------------------------------

bike$workingday <- factor(
  bike$workingday,
  levels = c(0, 1),
  labels = c("Non-working Day", "Working Day")
)


# ------------------------------------------------------------
# 5. Mengubah holiday menjadi kategori
# ------------------------------------------------------------

bike$holiday <- factor(
  bike$holiday,
  levels = c(0, 1),
  labels = c("No", "Yes")
)


# ------------------------------------------------------------
# 6. Membuat variabel tahun
# ------------------------------------------------------------

bike$year <- factor(
  bike$yr,
  levels = c(0, 1),
  labels = c("2011", "2012")
)


# ------------------------------------------------------------
# 7. Mengecek hasil cleaning
# ------------------------------------------------------------

str(bike)

print(head(bike))

print(summary(bike))