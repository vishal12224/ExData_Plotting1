
# Coursera EDA Project 1
# Plot 3 - Energy Sub Metering

# Read household electricity dataset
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

# Convert sub-metering values to numeric
data_subset$Sub_metering_1 <-
  as.numeric(data_subset$Sub_metering_1)

data_subset$Sub_metering_2 <-
  as.numeric(data_subset$Sub_metering_2)

data_subset$Sub_metering_3 <-
  as.numeric(data_subset$Sub_metering_3)

# Create date and time
datetime <- strptime(
  paste(data_subset$Date, data_subset$Time),
  format = "%Y-%m-%d %H:%M:%S"
)

# Generate Plot 3
png("plot3.png", width = 480, height = 480)

plot(
  datetime,
  data_subset$Sub_metering_1,
  type = "l",
  col = "black",
  ylim = c(0, 40),
  xlab = "",
  ylab = "Energy sub metering"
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
  cex = 0.8
)

dev.off()
