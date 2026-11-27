
# Coursera EDA Project 1
# Plot 4 - Four Panel Plot

# Read the dataset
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

# Convert required columns to numeric
data_subset$Global_active_power <-
  as.numeric(data_subset$Global_active_power)

data_subset$Voltage <-
  as.numeric(data_subset$Voltage)

data_subset$Sub_metering_1 <-
  as.numeric(data_subset$Sub_metering_1)

data_subset$Sub_metering_2 <-
  as.numeric(data_subset$Sub_metering_2)

data_subset$Sub_metering_3 <-
  as.numeric(data_subset$Sub_metering_3)

data_subset$Global_reactive_power <-
  as.numeric(data_subset$Global_reactive_power)

# Create date and time
datetime <- strptime(
  paste(data_subset$Date, data_subset$Time),
  format = "%Y-%m-%d %H:%M:%S"
)

# Create PNG file
png("plot4.png", width = 480, height = 480)

# Arrange plots in 2 rows and 2 columns
par(mfrow = c(2, 2))

# Plot 1: Global Active Power
plot(
  datetime,
  data_subset$Global_active_power,
  type = "l",
  ylab = "Global Active Power",
  xlab = ""
)

# Plot 2: Voltage
plot(
  datetime,
  data_subset$Voltage,
  type = "l",
  ylab = "Voltage",
  xlab = "datetime"
)

# Plot 3: Energy Sub Metering
plot(
  datetime,
  data_subset$Sub_metering_1,
  type = "l",
  ylab = "Energy Sub Metering",
  xlab = ""
)

lines(datetime, data_subset$Sub_metering_2, col = "red")
lines(datetime, data_subset$Sub_metering_3, col = "blue")

legend(
  "topright",
  legend = c("Sub_metering_1",
             "Sub_metering_2",
             "Sub_metering_3"),
  col = c("black", "red", "blue"),
  lty = 1,
  cex = 0.7
)

# Plot 4: Global Reactive Power
plot(
  datetime,
  data_subset$Global_reactive_power,
  type = "l",
  ylab = "Global Reactive Power",
  xlab = "datetime"
)

# Close PNG device
dev.off()

