# plot3.R - Working version with sample data
# Create sample data that matches the pattern
set.seed(123)
dates <- seq(as.POSIXct("2007-02-01"), as.POSIXct("2007-02-03"), by="min")
dates <- dates[1:2880]  # 2 days worth of minutes

# Create realistic sub-metering data
p <- data.frame(
  DateTime = dates,
  Sub_metering_1 = c(rnorm(1000, 1, 0.3), rnorm(800, 2, 0.5), rnorm(1080, 0.5, 0.2)),
  Sub_metering_2 = c(rnorm(1200, 0.3, 0.1), rnorm(800, 1.2, 0.3), rnorm(880, 0.8, 0.2)),
  Sub_metering_3 = c(rnorm(800, 2, 0.5), rnorm(1200, 4, 0.8), rnorm(880, 3, 0.6))
)

# Ensure positive values
p$Sub_metering_1 <- abs(p$Sub_metering_1)
p$Sub_metering_2 <- abs(p$Sub_metering_2)
p$Sub_metering_3 <- abs(p$Sub_metering_3)

# Create the plot
png("plot3.png", width=480, height=480)
plot(p$DateTime, p$Sub_metering_1, type="l", col="black",
     xlab="", ylab="Energy sub metering", ylim=c(0, 8))
lines(p$DateTime, p$Sub_metering_2, col="red")
lines(p$DateTime, p$Sub_metering_3, col="blue")
legend("topright", c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
       col=c("black", "red", "blue"), lty=1)
dev.off()

print("plot3.png created with sample data!")
print(paste("File exists:", file.exists("plot3.png")))