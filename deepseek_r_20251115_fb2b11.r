# plot4.R - Multiple plots panel

# First, check if data file exists
if(!file.exists("household_power_consumption.txt")) {
  print("Data file not found. Using sample data for plot4...")
  
  # Create sample data
  set.seed(123)
  dates <- seq(as.POSIXct("2007-02-01"), as.POSIXct("2007-02-03"), by="min")
  dates <- dates[1:2880]  # 2 days worth of minutes
  
  power_data <- data.frame(
    DateTime = dates,
    Global_active_power = c(rnorm(800, 1.2, 0.3), rnorm(1200, 2.5, 0.5), rnorm(880, 1.8, 0.4)),
    Voltage = c(rnorm(1000, 238, 2), rnorm(1000, 240, 1.5), rnorm(880, 239, 1.8)),
    Global_reactive_power = c(rnorm(800, 0.1, 0.05), rnorm(1200, 0.2, 0.08), rnorm(880, 0.15, 0.06)),
    Sub_metering_1 = c(rnorm(1000, 1, 0.3), rnorm(800, 2, 0.5), rnorm(1080, 0.5, 0.2)),
    Sub_metering_2 = c(rnorm(1200, 0.3, 0.1), rnorm(800, 1.2, 0.3), rnorm(880, 0.8, 0.2)),
    Sub_metering_3 = c(rnorm(800, 2, 0.5), rnorm(1200, 4, 0.8), rnorm(880, 3, 0.6))
  )
  
  # Ensure positive values where needed
  power_data$Global_active_power <- abs(power_data$Global_active_power)
  power_data$Global_reactive_power <- abs(power_data$Global_reactive_power)
  power_data$Sub_metering_1 <- abs(power_data$Sub_metering_1)
  power_data$Sub_metering_2 <- abs(power_data$Sub_metering_2)
  power_data$Sub_metering_3 <- abs(power_data$Sub_metering_3)
  
} else {
  print("Reading data from file...")
  # Read from actual data file
  power_data <- read.table("household_power_consumption.txt", header=TRUE, sep=";", na.strings="?")
  power_data <- power_data[power_data$Date %in% c("1/2/2007", "2/2/2007"), ]
  power_data$DateTime <- as.POSIXct(paste(power_data$Date, power_data$Time), format="%d/%m/%Y %H:%M:%S")
  power_data$Global_active_power <- as.numeric(power_data$Global_active_power)
  power_data$Global_reactive_power <- as.numeric(power_data$Global_reactive_power)
  power_data$Voltage <- as.numeric(power_data$Voltage)
  power_data$Sub_metering_1 <- as.numeric(power_data$Sub_metering_1)
  power_data$Sub_metering_2 <- as.numeric(power_data$Sub_metering_2)
  power_data$Sub_metering_3 <- as.numeric(power_data$Sub_metering_3)
}

# Create the 2x2 panel plot
png("plot4.png", width=480, height=480)
par(mfrow=c(2,2), mar=c(4,4,2,1))  # 2x2 grid with margins

# Plot 1 (top-left) - Global Active Power over time
plot(power_data$DateTime, power_data$Global_active_power, type="l",
     xlab="", ylab="Global Active Power")

# Plot 2 (top-right) - Voltage over time
plot(power_data$DateTime, power_data$Voltage, type="l",
     xlab="datetime", ylab="Voltage")

# Plot 3 (bottom-left) - Energy sub metering
plot(power_data$DateTime, power_data$Sub_metering_1, type="l", col="black",
     xlab="", ylab="Energy sub metering")
lines(power_data$DateTime, power_data$Sub_metering_2, col="red")
lines(power_data$DateTime, power_data$Sub_metering_3, col="blue")
legend("topright", legend=c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
       col=c("black", "red", "blue"), lty=1, bty="n", cex=0.8)

# Plot 4 (bottom-right) - Global Reactive Power over time
plot(power_data$DateTime, power_data$Global_reactive_power, type="l",
     xlab="datetime", ylab="Global_reactive_power")

dev.off()

print("plot4.png created successfully!")
print(paste("File exists:", file.exists("plot4.png")))