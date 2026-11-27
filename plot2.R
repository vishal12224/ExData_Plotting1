
# Coursera EDA Project 1
# Plot 2 - Global Active Power

data <- read.table(
  "household_power_consumption.txt",
  header = TRUE,
  sep = ";",
  na.strings = "?",
  stringsAsFactors = FALSE
)

# Convert date
data$Date <- as.Date(data$Date, format = "%d/%m/%Y")

# Select February 1 and 2, 2007
data_subset <- data[
  data$Date >= as.Date("2007-02-01") &
    data$Date <= as.Date("2007-02-02"),
]

# Convert power values
data_subset$Global_active_power <-
  as.numeric(data_subset$Global_active_power)

# Create date and time
datetime <- strptime(
  paste(data_subset$Date, data_subset$Time),
  format = "%Y-%m-%d %H:%M:%S"
)

# Generate Plot 2
png("plot2.png", width = 480, height = 480)

plot(
  datetime,
  data_subset$Global_active_power,
  type = "l",
  xlab = "",
  ylab = "Global Active Power (kilowatts)"
)

dev.off()
