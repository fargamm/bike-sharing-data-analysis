# ============================================================
# Project: Bike Sharing Data Analysis
# Part 1 : Data Exploration
# ============================================================

# Membersihkan environment
rm(list = ls())

# Membaca dataset
bike <- read.csv("data/day.csv")

# Menampilkan 6 data pertama
print(head(bike))

# Melihat dimensi dataset
print(dim(bike))

# Melihat struktur dataset
str(bike)

# Statistik deskriptif
print(summary(bike))

# Mengecek missing values
print(colSums(is.na(bike)))