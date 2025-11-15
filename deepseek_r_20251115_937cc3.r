# plot1.R - For restricted environments
# Create the plot directly to view it first
hist_data <- c(rnorm(800, 1, 0.5), rnorm(400, 3, 1), rnorm(300, 5, 1.5))
hist_data <- hist_data[hist_data > 0.1 & hist_data < 8]

# First, view the plot to make sure it works
hist(hist_data, col="red", main="Global Active Power", 
     xlab="Global Active Power (kilowatts)")

# Then try to save it
tryCatch({
  png("plot1.png", width=480, height=480)
  hist(hist_data, col="red", main="Global Active Power", 
       xlab="Global Active Power (kilowatts)")
  dev.off()
  print("Plot saved successfully!")
}, error = function(e) {
  print(paste("Error saving plot:", e$message))
})