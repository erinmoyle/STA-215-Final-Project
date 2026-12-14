#Load the readr
library(readr)

#Load data.csv from the working directory
data <- read_delim("data.csv")

#Run the three checks
dim(data)
names(data)
summary(data)

#Descriptive statistics for table one

#for first quantitative variable: income
data$income10k <- data$mean_income/10000
summary(data$income10k)
mean(data$income10k)
sd(data$income10k)
min(data$income10k)
max(data$income10k)

#for second quantitative variable: energy
summary(data$energy_usuage)
mean(data$energy_usuage)
sd(data$energy_usuage)
min(data$energy_usuage)
max(data$energy_usuage)

#Linear Regression
linear_relationship <- lm(energy_usuage ~ income10k, data = data)
summary(linear_relationship)

# Create scatter plot
plot(energy_usuage ~ income10k, data = data)
# add x line and y line for means
meany <- mean(data$energy_usuage)
meanx <- mean(data$income10k)

abline(h = meany, col = "black")
abline(v = meanx, col = "black")

# Add the linear regression line to the scatter plot
abline(linear_relationship, col = "red")
