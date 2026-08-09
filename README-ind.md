# Portofolio R Programming: Analisis Data Bike Sharing

## Gambaran Umum

Project ini dibuat untuk menunjukkan kemampuan praktis dalam menggunakan **bahasa pemrograman R untuk analisis dan visualisasi data** menggunakan dataset Bike Sharing dari UCI Machine Learning Repository.

Analisis mencakup alur lengkap mulai dari eksplorasi data awal, pembersihan dan transformasi data, exploratory data analysis (EDA), visualisasi data, analisis korelasi, hingga regresi linear.

## Tujuan

Tujuan dari project ini adalah:

- Memahami struktur dataset nyata
- Melakukan data cleaning dan data transformation
- Melakukan exploratory data analysis (EDA)
- Membuat visualisasi data yang informatif
- Menganalisis hubungan antarvariabel
- Melakukan analisis korelasi
- Menerapkan regresi linear sederhana
- Menginterpretasikan hasil analisis statistik

## Tools dan Package R

- R
- VS Code
- tidyverse
- dplyr
- ggplot2

## Dataset

Project ini menggunakan **Bike Sharing Dataset** dari UCI Machine Learning Repository.

Dataset harian yang digunakan terdiri dari **731 observasi dan 16 variabel awal**, di antaranya:

- Tanggal
- Musim
- Kondisi cuaca
- Temperatur
- Kelembapan
- Kecepatan angin
- Status hari kerja
- Jumlah pengguna casual
- Jumlah pengguna terdaftar
- Total penyewaan sepeda

## Alur Analisis

### 1. Eksplorasi Data Awal

Pada tahap awal dilakukan pemeriksaan terhadap:

- Dimensi dataset
- Tipe data setiap variabel
- Statistik deskriptif
- Missing values
- Struktur dataset

Script:

`01_data_exploration.R`

### 2. Data Cleaning dan Transformation

Pada tahap ini, beberapa variabel diubah agar lebih mudah digunakan dalam proses analisis.

Transformasi yang dilakukan antara lain:

- Mengubah tanggal dari tipe character menjadi Date
- Mengubah kode musim menjadi kategori
- Mengubah kode kondisi cuaca menjadi kategori deskriptif
- Mengubah indikator hari kerja menjadi factor
- Menambahkan variabel tahun

Script:

`02_data_cleaning.R`

### 3. Exploratory Data Analysis

Pada tahap ini, dilakukan analisis eksploratif untuk mengetahui pola penyewaan sepeda berdasarkan:

- Musim
- Kondisi cuaca
- Hari kerja
- Tahun

Rata-rata jumlah penyewaan sepeda secara keseluruhan adalah sekitar **4.504 penyewaan per hari**.

Musim Fall memiliki rata-rata penyewaan harian tertinggi, sedangkan Spring memiliki rata-rata terendah.

### 4. Visualisasi Data

Beberapa visualisasi dibuat menggunakan `ggplot2`.

#### Tren Penyewaan Sepeda Harian

![Tren Penyewaan Harian](output/01_daily_rental_trend.png)

#### Rata-rata Penyewaan Berdasarkan Musim

![Penyewaan Berdasarkan Musim](output/02_rentals_by_season.png)

#### Rata-rata Penyewaan Berdasarkan Kondisi Cuaca

![Penyewaan Berdasarkan Cuaca](output/03_rentals_by_weather.png)

#### Hubungan Temperatur dan Jumlah Penyewaan

![Temperatur vs Penyewaan](output/04_temperature_vs_rentals.png)

### 5. Analisis Statistik

Analisis korelasi Pearson menunjukkan adanya hubungan positif antara temperatur dan jumlah penyewaan sepeda harian:

**r = 0,627**

Hubungan tersebut signifikan secara statistik:

**p < 0,001**

Hasil regresi linear sederhana menghasilkan:

**R² = 0,394**

Artinya, temperatur dapat menjelaskan sekitar **39,4% variasi jumlah penyewaan sepeda harian**.

## Insight Utama

Beberapa temuan utama dari analisis adalah:

- Jumlah penyewaan sepeda berbeda cukup besar antar musim.
- Musim Fall memiliki rata-rata penyewaan harian tertinggi.
- Kondisi cuaca cerah berkaitan dengan jumlah penyewaan yang lebih tinggi.
- Penyewaan turun cukup signifikan pada kondisi hujan ringan atau salju.
- Rata-rata penyewaan harian meningkat cukup besar dari tahun 2011 ke 2012.
- Temperatur memiliki hubungan positif dan signifikan terhadap jumlah penyewaan sepeda.
- Temperatur bukan satu-satunya faktor yang memengaruhi jumlah penyewaan.

## Struktur Repository

```text
R-Data-Analysis-Portfolio/
├── README.md
├── data/
│   └── day.csv
├── output/
│   ├── 01_daily_rental_trend.png
│   ├── 02_rentals_by_season.png
│   ├── 03_rentals_by_weather.png
│   └── 04_temperature_vs_rentals.png
└── scripts/
    ├── 01_data_exploration.R
    ├── 02_data_cleaning.R
    ├── 03_exploratory_data_analysis.R
    ├── 04_data_visualization.R
    └── 05_statistical_analysis.R