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

##Discharge

# Replace "file_path.xlsx" with the actual path to your Excel file
discharge_ft3 <- read_excel("Bangor_Discharge_June23-July23.xlsx")

# View the first few rows of the data
head(discharge_ft3)

# Save the data from excel_data to a CSV file
write.csv(discharge_ft3, file = "Bangor_Discharge_ft3.csv", row.names = FALSE)

# Read the CSV file into a data frame
Discharge_data_csv <- read.csv("Bangor_Discharge_ft3.csv")

Date.Time <- Discharge_data_csv$Date_Time

discharge <- Discharge_data_csv$Discharge.ft.3.s

discharge_data <- data.frame(Date.Time, discharge)

# Assuming the time column is named "Time" and in a format like "YYYY-MM-DD HH:MM:SS"
discharge_data$Date.Time <- as.POSIXct(discharge_data$Date.Time, format = "%Y-%m-%d %H:%M:%S")

write.csv(discharge_data, file = "Bangor_discharge.csv", row.names = FALSE)
