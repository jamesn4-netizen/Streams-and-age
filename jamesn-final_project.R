#Data importing
library(readr)

data <- read_delim("data.csv")

#Data cleaning
dim(data)
names(data)
summary(data)

#Data Analysis
sd(data$age)
sd(data$streams)

#Visualization
#linear regression
linear_model <- lm(streams ~ age, data = data)
summary(linear_model)

linear_plot <- plot(data$age, data$streams)
print(linear_plot)

# add x line and y line for means
meany <- mean(data$streams)
meanx <- mean(data$age)

abline(v = meanx, col = "black")
abline(h = meany, col = "black")
abline(linear_model, col = "red")
