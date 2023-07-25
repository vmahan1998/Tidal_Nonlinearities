# Load the readxl package
library(readxl)
library(tidyverse)


# Replace "file_path.xlsx" with the actual path to your Excel file
WL_data_ft <- read_excel("Bangor_WaterLevel_June23-July23.xlsx")

# View the first few rows of the data
head(WL_data)

# Save the data from excel_data to a CSV file
write.csv(WL_data_ft, file = "Bangor_WL_ft.csv", row.names = FALSE)

# Read the CSV file into a data frame
WL_data_csv <- read.csv("Bangor_WL_ft.csv")

  
Meters <- WL_data_csv$Feet * 0.3048 #convert feet to meters

Date.Time <- WL_data_csv$Date.Time

WL_data_m <- data.frame(Date.Time, Meters)

# Assuming the time column is named "Time" and in a format like "YYYY-MM-DD HH:MM:SS"
WL_data_m$Date.Time <- as.POSIXct(WL_data_m$Date.Time, format = "%Y-%m-%d %H:%M:%S")

write.csv(WL_data_m, file = "Bangor_WL_m.csv", row.names = FALSE)

WL_data_m.mat <- as.matrix(WL_data_m)

file_path

write.table(WL_data_m.mat, file = file_path, sep = "\t", row.names = FALSE, col.names = FALSE)
