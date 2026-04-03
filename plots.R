data <- read.table("household_power_consumption.txt",
                   header = TRUE,
                   sep = ";",
                   na.strings = "?",
                   stringsAsFactors = FALSE)

data$Date <- as.Date(data$Date, format = "%d/%m/%Y")

data <- subset(data,
               Date == as.Date("2007-02-01") |
               Date == as.Date("2007-02-02"))

data$Datetime <- strptime(paste(data$Date, data$Time),
                         format = "%Y-%m-%d %H:%M:%S")

png("plot1.png", width=480, height=480)
hist(data$Global_active_power, col="red")
dev.off()

png("plot2.png", width=480, height=480)
plot(data$Datetime, data$Global_active_power, type="l")
dev.off()

png("plot3.png", width=480, height=480)
plot(data$Datetime, data$Sub_metering_1, type="l")
lines(data$Datetime, data$Sub_metering_2, col="red")
lines(data$Datetime, data$Sub_metering_3, col="blue")
dev.off()

png("plot4.png", width=480, height=480)
par(mfrow=c(2,2))
plot(data$Datetime, data$Global_active_power, type="l")
plot(data$Datetime, data$Voltage, type="l")
plot(data$Datetime, data$Sub_metering_1, type="l")
plot(data$Datetime, data$Global_reactive_power, type="l")
dev.off()
