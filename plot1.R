
# Coursera Exploratory Data Analysis
# Course Project 1 - Plot 1

# Download the dataset if it is not available
if (!file.exists("household_power_consumption.txt")) {
  download.file(
    "https://d396qusza40orc.cloudfront.net/exdata%2Fdata%2Fhousehold_power_consumption.zip",
    "household_power_consumption.zip",
    mode = "wb"
  )
  unzip("household_power_consumption.zip")
}

# Read the household power consumption data
data <- read.table(
  "household_power_consumption.txt",
  header = TRUE,
  sep = ";",
  na.strings = "?",
  stringsAsFactors = FALSE
)

# Select data for February 1 and 2, 2007
data$Date <- as.Date(data$Date, format = "%d/%m/%Y")

data_subset <- data[
  data$Date >= as.Date("2007-02-01") &
    data$Date <= as.Date("2007-02-02"), 
]

# Convert Global Active Power to numeric
data_subset$Global_active_power <-
  as.numeric(data_subset$Global_active_power)

# Create PNG histogram
png("plot1.png", width = 480, height = 480)

hist(
  data_subset$Global_active_power,
  col = "red",
  main = "Global Active Power",
  xlab = "Global Active Power (kilowatts)",
  ylab = "Frequency"
)

dev.off()

