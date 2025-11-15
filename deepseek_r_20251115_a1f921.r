# Minimal working version
p <- read.table("household_power_consumption.txt", header=TRUE, sep=";", na.strings="?")
p <- p[p$Date %in% c("1/2/2007", "2/2/2007"), ]
p$DateTime <- as.POSIXct(paste(p$Date, p$Time), format="%d/%m/%Y %H:%M:%S")
p$Global_active_power <- as.numeric(p$Global_active_power)

png("plot2.png", width=480, height=480)
plot(p$DateTime, p$Global_active_power, type="l", xlab="", ylab="Global Active Power (kilowatts)")
dev.off()
cat("Done!\n")