# R code from exploration.Rmd. Run from this directory with Rscript exploration.R.

# 01 | import and cleaning
#I had installed janitor to clean the names in the data set
#There are some special symboles that needed to be removes, such as °C.

library(janitor)

données <- read.csv("data/rentals.csv", check.names = F) 
#check.names = F to ignore the symbols found in the data.

données <- clean_names(données)
#removes unwanted symbols

# 02 | head
head(données, n = 24) #to analyse the first 24 hours recorded

# 03 | structure
str(données) #view the structure
dim(données) #gives the dimension: length, columns
sum(is.na(données))
#we use is.na to analyse the missing values in the data frame 
#we apply sum() to give us the number of missing values
invisible(na.omit(données)) #remove unwanted values
#invisible to hide the results

# 04 | summary-statistics
summary(données)

#give the summary statistics per column
#However, I wish to not show to summary as there are 8760 rows
#Which is not appropriate for a short analysis.

# 05 | variances
#We may calculate the variances for the values that are numeric, 
#excluding date and hour. Variance is not given by the function sum().

library(gridExtra)

v1 <- var(données$rented_bike_count)
v2 <- var(données$temperature_c)
v3 <- var(données$humidity_percent)
v4<- var(données$wind_speed_m_s)
v5 <- var(données$visibility_10m)
v6 <- var(données$dew_point_temperature_c)
v7 <- var(données$solar_radiation_mj_m2)
v8 <- var(données$rainfall_mm)
v9 <- var(données$snowfall_cm)

#I had used cat() instead of simply printing out a data.frame(), 
#the reason is that I wanted to try something new from lab 1. 

cat("Here are the variations: ", "\n" , "\nRented Bike count: ", v1, "\nTemperature (°C): ",  v2, "\nHumidity (%): " , v3, "\nWind Speed (m/s): ", v4, "\nVisibility (10m): ", v5, "\nDew Point Temperature (°C): ", v6,"\nSolar Radiation (mj/m2): ", v7, "\nRainfall (mm)", v8,"\nSnowfall (cm)", v9)

# 06 | standard deviation
#A separate chunk to calculate the standard deviation of only 
#the numerical values in the data set

sd1 <- sd(données$rented_bike_count)
sd2 <- sd(données$temperature_c)
sd3 <- sd(données$humidity_percent)
sd4 <- sd(données$wind_speed_m_s)
sd5 <- sd(données$visibility_10m)
sd6 <- sd(données$dew_point_temperature_c)
sd7 <- sd(données$solar_radiation_mj_m2)
sd8 <- sd(données$rainfall_mm)
sd9 <- sd(données$snowfall_cm)

cat("Here are the Standard Deviations: ", "\n" , "\nRented Bike count: ", sd1, "\nTemperature (°C): ",  sd2, "\nHumidity (%): " , sd3, "\nWind Speed (m/s): ", sd4, "\nVisibility (10m): ", sd5, "\nDew Point Temperature (°C): ", sd6,"\nSolar Radiation (mj/m2): ", sd7, "\nRainfall (mm)", sd8,"\nSnowfall (cm)", sd9)

# 07 | asfactors
as.factor(données$hour)
#I consider hour as a factor in this database, as we are analyzing the 
#rented bikes per hour. The other factors are obvious to consider as factors
as.factor(données$seasons) 
as.factor(données$holiday)
as.factor(données$functioning_day)
as.factor(données$date)

# 08 | correlations
numhour <- as.numeric(données$hour)

co1 <- cor(données$rented_bike_count, numhour)
co2 <- cor(données$rented_bike_count, données$temperature_c)
co3 <- cor(données$rented_bike_count, données$humidity_percent)
co4 <- cor(données$rented_bike_count, données$wind_speed_m_s)
co5 <- cor(données$rented_bike_count, données$dew_point_temperature_c)
co6 <- cor(données$rented_bike_count, données$solar_radiation_mj_m2)
co7 <- cor(données$rented_bike_count, données$rainfall_mm)
co8 <- cor(données$rented_bike_count, données$snowfall_cm)

cat("We test the correlation between the numerical values and the number of bikes rented: ", "\n", "\nHour: ", co1, "\nTemperature (°C): ", co2, "\nHumidity (%): ", co3, "\nWind Speed (m/s): ", co4, "\nDew Point Temperature (°C): ", co5, "\nSolar Radiation (mj/m2): ", co6, "\nRainfall (mm): ", co7, "\nSnowfall(cm): ", co8)

données$hour <- as.factor(données$hour) #return hour to a factor

# 09 | categorical data analysis
library(ggplot2)

#This chunk is for visualizing categorical values

ggplot(données, aes(x = seasons)) +
  geom_bar(fill = "steelblue") +
  theme_minimal() +
  labs(title = "Seasons", x = "Seasons", y = "Number of days")

ggplot(données, aes(x = holiday)) +
  geom_bar(fill = "steelblue") +
  theme_minimal() +
  labs(title = "Holidays", x = "Holidays", y = "Number of days")

ggplot(données, aes(x = functioning_day)) +
  geom_bar(fill = "steelblue") +
  theme_minimal() +
  labs(title = "Categorization of working days", x = "Working day", y = "Count")

#I feel that a bar graph of hour and dates are unneeded.

# 10 | continuous data analysis
library(ggplot2)
library(gridExtra)
library(ggpubr)



h1 <- ggplot(données, aes(x = rented_bike_count)) +
  geom_histogram(bins = 20, fill = "steelblue", color = "black") +
  labs(title = "Rented Bike Count", x = "Number of Bikes Rented", y = "Frequency") + theme_minimal()

h2 <- ggplot(données, aes(x = temperature_c)) +
  geom_histogram(bins = 20, fill = "steelblue", color = "black") +
  labs(title = "Temperature (°C)", x = "Temperature", y = "Count") + theme_minimal()

h3 <- ggplot(données, aes(x = humidity_percent)) +
  geom_histogram(bins = 20, fill = "steelblue", color = "black") +
  labs(title = "Humidity (%)", x = "Humidity", y = "Frequency") + theme_minimal()

h4 <- ggplot(données, aes(x = wind_speed_m_s)) +
  geom_histogram(bins = 20, fill = "steelblue", color = "black") +
  labs(title = "Wind Speed (m/s)", x = "Wind Speed", y = "Frequency") + theme_minimal()

h5 <- ggplot(données, aes(x = visibility_10m)) +
  geom_histogram(bins = 20, fill = "steelblue", color = "black") +
  labs(title = "Visibility (10m)", x = "Visibility", y = "Frequency") + theme_minimal()

h6 <- ggplot(données, aes(x = dew_point_temperature_c)) +
  geom_histogram(bins = 20, fill = "steelblue", color = "black") +
  labs(title = "Dew Point Temperature ", x = "Temperature (°C)", y = "Frequency") + theme_minimal()

h7 <- ggplot(données, aes(x = solar_radiation_mj_m2)) +
  geom_histogram(bins = 20, fill = "steelblue", color = "black") +
  labs(title = "Solar Radiation (Mj/m2)", x = "Solar Radiation", y = "Frequency") + theme_minimal()

h8 <- ggplot(données, aes(x = rainfall_mm)) +
  geom_histogram(bins = 20, fill = "steelblue", color = "black") +
  labs(title = "Rainfall (mm)", x = "Millimetres of rainfall", y = "Frequency") + theme_minimal()

h9 <- ggplot(données, aes(x = snowfall_cm)) +
  geom_histogram(bins = 20, fill = "steelblue", color = "black") +
  labs(title = "Snowfall(cm)", x = "Centimetres of snow", y = "Frequency") + theme_minimal()


ggarrange(h1, h2, h3, h4, h5, h6, h7, h8, h9, ncol = 2)

# 11 | scatter plots
# Scatter plot

#I left hour as a factor
ggplot(données, aes(x = hour, y = rented_bike_count)) +
  geom_point(color = "steelblue") +
  theme_minimal() +
  labs(title = "Rented Bike Count compared to Hour", x = "Hour", y = "Bike Count")

ggplot(données, aes(x = temperature_c, y = rented_bike_count)) +
  geom_point(color = "steelblue") +
  theme_minimal() +
  labs(title = "Rented Bike Count and Temperature (°C)", x = "Temperature", y = "Bike Count")

ggplot(données, aes(x = humidity_percent, y = rented_bike_count)) +
  geom_point(color = "steelblue") +
  theme_minimal() +
  labs(title = "Rented Bike Count and Humidity (%)", x = "Humidity", y = "Bike Count")

ggplot(données, aes(x = wind_speed_m_s, y = rented_bike_count)) +
  geom_point(color = "steelblue") +
  theme_minimal() +
  labs(title = "Rented Bike Count and Wind Speed (m/s)", x = "Wind Speed (m/s)", y = "Bike Count")

ggplot(données, aes(x = visibility_10m, y = rented_bike_count)) +
  geom_point(color = "steelblue") +
  theme_minimal() +
  labs(title = "Rented Bike Count and Visibility (10m)", x = "Visibility", y = "Bike Count")

ggplot(données, aes(x = dew_point_temperature_c, y = rented_bike_count)) +
  geom_point(color = "steelblue") +
  theme_minimal() +
  labs(title = "Rented Bike Count and Dew Point Temperature (°C)", x = "Dew Point Temperature", y = "Bike Count")

ggplot(données, aes(x = solar_radiation_mj_m2, y = rented_bike_count)) +
  geom_point(color = "steelblue") +
  theme_minimal() +
  labs(title = "Rented Bike Count and Solar Radiation (mj/m2)", x = "Solar Radiation", y = "Bike Count")

ggplot(données, aes(x = rainfall_mm, y = rented_bike_count)) +
  geom_point(color = "steelblue") +
  theme_minimal() +
  labs(title = "Rented Bike Count and Rainfall (mm)", x = "Rainfall", y = "Bike Count")

ggplot(données, aes(x = snowfall_cm, y = rented_bike_count)) +
  geom_point(color = "steelblue") +
  theme_minimal() +
  labs(title = "Rented Bike Count and Snowfall(cm)", x = "Functioning days", y = "Bike Count")

ggplot(données, aes(x = seasons, y = rented_bike_count)) +
  geom_point(color = "steelblue") +
  theme_minimal() +
  labs(title = "Rented Bike Count and Seasons", x = "Seasons", y = "Bike Count")

ggplot(données, aes(x = holiday, y = rented_bike_count)) +
  geom_point(color = "steelblue") +
  theme_minimal() +
  labs(title = "Rented Bike Count and Holidays", x = "Holidays", y = "Bike Count")

ggplot(données, aes(x = functioning_day, y = rented_bike_count)) +
  geom_point(color = "steelblue") +
  theme_minimal() +
  labs(title = "Rented Bike Count and Functioning days", x = "Functioning days", y = "Bike Count")

# 12 | boxplots and outliers
b1 <- ggplot(données, aes(y = rented_bike_count)) +
  geom_boxplot(fill = "steelblue", color = "black") +
  labs(title = "Rented Bike Count", y = "Count") +
  theme_minimal()

b2 <- ggplot(données, aes(y = temperature_c)) +
  geom_boxplot(fill = "steelblue", color = "black") +
  labs(title = "Temperature (°C)", y = "Temperature") +
  theme_minimal()

b3 <- ggplot(données, aes(y = humidity_percent)) +
  geom_boxplot(fill = "steelblue", color = "black") +
  labs(title = "Humidty(%)", y = "Pourcentage") +
  theme_minimal()

b4 <- ggplot(données, aes(y = wind_speed_m_s)) +
  geom_boxplot(fill = "steelblue", color = "black") +
  labs(title = "Wind Speed (m/s)", y = "Wind Speed") +
  theme_minimal()

b5 <- ggplot(données, aes(y = visibility_10m)) +
  geom_boxplot(fill = "steelblue", color = "black") +
  labs(title = "Visibility (10m)", y = "Visibility") +
  theme_minimal()

b6 <- ggplot(données, aes(y = dew_point_temperature_c)) +
  geom_boxplot(fill = "steelblue", color = "black") +
  labs(title = "Dew Point Temperature (°C)", y = "Temperature") +
  theme_minimal()

b7 <- ggplot(données, aes(y = solar_radiation_mj_m2)) +
  geom_boxplot(fill = "steelblue", color = "black") +
  labs(title = "Solar Radiation (mj/m2)", y = "Solar Radiation") +
  theme_minimal()

b8 <- ggplot(données, aes(y = rainfall_mm)) +
  geom_boxplot(fill = "steelblue", color = "black") +
  labs(title = "Rainfall (mm)", y = "Rainfall") +
  theme_minimal()

b9 <- ggplot(données, aes(y = snowfall_cm)) +
  geom_boxplot(fill = "steelblue", color = "black") +
  labs(title = "Snowfall (cm)", y = "Rainfall") +
  theme_minimal()

#I used the function ggarrange() from ggpubr instead of grid.arrange() 
#as I wanted to have many pages.

ggarrange( b1, b2, b3, b4, b5, b6, b7, b8, b9, ncol = 2)

# 13 | mean and median
#The mean and the median were already given in the summary statistics above, but I assume that it would be wise to compare the two variables directly here as proposed in the document

m1 <- mean(données$rented_bike_count)
me1 <- median(données$rented_bike_count)

m2 <- mean(données$temperature_c)
me2 <- median(données$temperature_c)

m3 <- mean(données$humidity_percent)
me3 <- median(données$humidity_percent)

m4 <- mean(données$wind_speed_m_s)
me4 <- median(données$wind_speed_m_s)

m5 <- mean(données$visibility_10m)
me5 <- median(données$visibility_10m)

m6 <- mean(données$dew_point_temperature_c)
me6 <- median(données$dew_point_temperature_c)

m7 <- mean(données$solar_radiation_mj_m2)
me7 <- median(données$solar_radiation_mj_m2)

m8 <- mean(données$rainfall_mm)
me8 <- median(données$rainfall_mm)

m9 <- mean(données$snowfall_cm)
me9 <- median(données$snowfall_cm)

vector_mean <- c(m1, m2, m3, m4, m5, m6, m7 ,m8, m9)


vector_median <- c(me1, me2, me3, me4, me5, me6, me7, me8, me9)

table <- data.frame(MEAN = vector_mean, MEDIAN = vector_median)

rownames(table) <- c("Rented bike count", "Temperature(°C)", "Humidity(%)", "Wind Speed (m/s)", "Visibility (10m)", "Dew Point Temperature (°C)", "Solar Radiation (mj/m2)", "Rainfall(mm)", "Snowfall(cm)" )

print(table)

# 14 | outliers
#Finally, we create a table for the outliers

out1 <- boxplot.stats(données$rented_bike_count)$out
out2 <- boxplot.stats(données$temperature_c)$out
out3 <- boxplot.stats(données$humidity_percent)$out
out4 <- boxplot.stats(données$wind_speed_m_s)$out
out5 <- boxplot.stats(données$visibility_10m)$out
out6 <- boxplot.stats(données$dew_point_temperature_c)$out
out7 <- boxplot.stats(données$solar_radiation_mj_m2)$out
out8 <- boxplot.stats(données$rainfall_mm)$out
out9 <- boxplot.stats(données$snowfall_cm)$out

names_vector <- c("Rented bike count", "Temperature(°C)", "Humidity(%)", "Wind Speed (m/s)", "Visibility (10m)", "Dew Point Temperature (°C)", "Solar Radiation (mj/m2)", "Rainfall(mm)", "Snowfall(cm)")

vector_outliers <- c(length(out1), length(out2), length(out3), length(out4), length(out5), length(out6), length(out7), length(out8), length(out9))

outliers_data <- data.frame("Outlier Count" = vector_outliers)

rownames(outliers_data) <- c("Rented Bike Count", "Temperature (°C)", "Humidity (%)", "Wind Speed (m/s)", "Visibility (10m)", "Dew Point Temperature (°C)", "Solar Radiation (mj/m2)", "Rainfall (mm)", "Snowfall (cm)" )

print(outliers_data)

# 15 | skewedness
library(moments)

skew1 <- skewness(données$rented_bike_count)
skew2 <- skewness(données$temperature_c)
skew3 <- skewness(données$humidity_percent)
skew4 <- skewness(données$wind_speed_m_s)
skew5 <- skewness(données$visibility_10m)
skew6 <- skewness(données$dew_point_temperature_c)
skew7 <- skewness(données$solar_radiation_mj_m2)
skew8 <- skewness(données$rainfall_mm)
skew9 <- skewness(données$snowfall_cm)

vector_skewedness <- c(skew1, skew2, skew3, skew4, skew5, skew6, skew7, skew8, skew9)

table4 <- data.frame(Skewness = vector_skewedness)

rownames(table4) <- c("Rented Bike Count", "Temperature (°C)", "Humidity (%)", "Wind Speed (m/s)", "Visibility (10m)", "Dew Point Temperature (°C)", "Solar Radiation (mj/m2)", "Rainfall (mm)", "Snowfall (cm)" )

print(table4)

# 16 | skewedness analysis
names_vector <- c("Rented Bike Count", "Temperature (°C)", "Humidity (%)", "Wind Speed (m/s)", "Visibility (10m)", "Dew Point Temperature (°C)", "Solar Radiation (mj/m2)", "Rainfall (mm)", "Snowfall (cm)")

#I am unfamiliar how to determine if something is symmetric
#so I had decided to compare the skewedness to the value 0.5

#Here is a simple for loop that I learned in my coding classes 
#that I had decided to apply in this project.

a <- 1
for (x in names_vector) {
  if (vector_skewedness[a] > 0.5){
    print(paste(names_vector[a], "is skewed to the right"))
  }else if (vector_skewedness[a] < -0.5) {
    print(paste(names_vector[a], "is skewed to the left "))
  }
  else { #it is central
    print(paste(names_vector[a], "is symmetric" ))
  }
  a = a + 1 #To traverse the elements in the vector
}

# 17 | comparing variance and standard deviation
#As I had already assigned variables to the variance and standard deviation 
#many lines of code above, I will reuse them to create a data frame

vector_variance <- c(v1, v2, v3, v4, v5, v6, v7, v8, v9)
vector_standard_deviation <- c(sd1, sd2, sd3, sd4, sd5, sd6, sd7, sd8, sd9)

table2 <- data.frame(Variance = vector_variance, "Standard Deviation" = vector_standard_deviation)

rownames(table2) = c("Rented Bike Count", "Temperature (°C)", "Humidity (%)", "Wind Speed (m/s)", "Visibility (10m)", "Dew Point Temperature (°C)", "Solar Radiation (mj/m2)", "Rainfall (mm)", "Snowfall (cm)" )

print(table2)

# 18 | Interquartile Range
#Despite the fact that summary(données) could easily give the interquartile 
#range of all the variables, I had decided to create a block of it's own 
#so that I may analyze each one carefully

iqr1 <- IQR(données$rented_bike_count)
iqr2 <- IQR(données$temperature_c)
iqr3 <- IQR(données$humidity_percent)
iqr4 <- IQR(données$wind_speed_m_s)
iqr5 <- IQR(données$visibility_10m)
iqr6 <- IQR(données$dew_point_temperature_c)
iqr7 <- IQR(données$solar_radiation_mj_m2)
iqr8 <- IQR(données$rainfall_mm)
iqr9 <- IQR(données$snowfall_cm)

vector_iqr <- c(iqr1, iqr2, iqr3, iqr4, iqr5, iqr6, iqr7, iqr8, iqr9)

table3 <- data.frame(IQR = vector_iqr)

rownames(table3) <- c("Rented Bike count", "Temperature (°C)", "Humidity (%)", "Wind Speed (m/s)", "Visibility (10m)", "Dew Point Temperature (°C)", "Solar Radiation (mj/m2)", "Rainfall (mm)", "Snowfall (cm)" )

print(table3)
