# R code from analysis.Rmd. Run from this directory with Rscript analysis.R.

# 01 | database
n <- 400 # Number of observations
regions <- c("North", "South", "East", "West")
spending_categories <- c("Food", "Clothing", "Electronics")

data <- data.frame(
  Region = sample(regions, n, replace = TRUE),
  Income = rnorm(n, mean = 50000, sd = 10000),
  Age = sample(20:70, n, replace = TRUE),
  Spending = rnorm(n, mean = 300, sd = 50),
  Category = sample(spending_categories, n, replace = TRUE)
)

# 02 | data exploration
head(data, n = 6) #We will analyse the first 6 entries in this dataset
summary(data) #We will receive a summary of this dataset
str(data) #We will see the structure of this dataset

# 03 | visual data exploration
#it would be wise to do a boxplot to compare two variables

library(ggplot2)
library(ggpubr)

b1 <- ggplot(data, aes(x = Region, y = Spending)) +
  geom_boxplot(fill = "steelblue", color = "black") +
  labs(title = "Spending per Region", y = "Spending") +
  theme_minimal()

b2 <- ggplot(data, aes(x = Region, y = Income)) +
  geom_boxplot(fill = "steelblue", color = "black") +
  labs(title = "Income per Region", y = "Income") +
  theme_minimal()

b3 <- ggplot(data, aes(x = Category, y = Spending)) +
  geom_boxplot(fill = "steelblue", color = "black") +
  labs(title = "Spending per Category", y = "Spending") +
  theme_minimal()

b4 <- ggplot(data, aes(x = Category, y = Income)) +
  geom_boxplot(fill = "steelblue", color = "black") +
  labs(title = "Income per Category", y = "Income") +
  theme_minimal()

ggarrange(b1, b2, b3, b4, ncol = 2)

# 04 | normality
#We would need to use the shapiro-Wilk test

shapiro.test(data$Spending[data$Category == "Food"])
shapiro.test(data$Spending[data$Category == "Clothing"])
shapiro.test(data$Spending[data$Category == "Electronics"])

#I had learned that when we create a dataset, we can access certain categories of a variable. In this case with spending, we can access it's categories: Food, Clothing, Electronics. In using data$Spending[], where [] acts as a way to access spending's categories.

# 05 | test the variace
#we apply an f-test to compare the variances between the categories

var.test(data$Spending[data$Category == "Food"], data$Spending[data$Category == "Clothing"])

var.test(data$Spending[data$Category == "Food"], data$Spending[data$Category == "Electronics"])

var.test(data$Spending[data$Category == "Clothing"], data$Spending[data$Category == "Electronics"])

# 06 | confidence intervals
t.test(data$Spending[data$Category == "Food"], data$Spending[data$Category == "Electronics"], var.equal = TRUE, conf.level = 0.90)

t.test(data$Spending[data$Category == "Food"], data$Spending[data$Category == "Clothing"], var.equal = TRUE, conf.level = 0.90)

t.test(data$Spending[data$Category == "Clothing"], data$Spending[data$Category == "Electronics"], var.equal = TRUE, conf.level = 0.90)

# 07 | importation and exploration
library(readxl) #We use this to read xls files

data2 <- read_excel("sat.xls")
#It would be wise to do basic data exploration
head(data2)
dim(data2)
str(data2)

# 08 | visualisation 1
#We are doing the steps in lab 5!

ggplot(data2, aes(x = math_SAT, y = univ_GPA )) +
  geom_point(aes(color="dodgerblue"))+
  theme(legend.position="none")+
  labs( title= "Math SAT Compared to Overall University GPA",
                  x = "Math SAT", y = "Overall University GPA")


ggplot(data2, aes(x = math_SAT, y = univ_GPA)) + geom_boxplot() +
    labs( title= "Math SAT Compared to Overall University GPA",
                  x = "Math SAT", y = "Overall University GPA")

# 09 | regression analysis
#Here is the basic linear regression between the university GPA and the math SAT. Y = univ_GPA (the respondant variable), X = Math_SAT the explicative variable.

model_fit <- lm(formula = univ_GPA ~ math_SAT, data = data2)
summary(model_fit)

# 10 | visualization of linearity
library(patchwork) 
library(gridExtra)

p1<-ggplot(model_fit, aes(sample = rstandard(model_fit))) + 
    geom_qq() +  stat_qq_line()+ labs(
  title    = "Normality of residuals",
  x        = "Theoretical Quantiles",
  y        = "Sample Quantiles")

p2<- ggplot(data2, aes(x = model_fit$residuals)) +
    geom_histogram(aes(y = ..density..),bins = 8, fill = 'steelblue', color = 'black') +
    labs(title = 'Histogram of Residuals', x = 'Residuals', y = 'Frequency')+geom_density(lwd = 1.2, linetype = 2,colour = 2)

p3 <- ggplot(model_fit, aes(.fitted, .resid)) + geom_point() + 
                  geom_hline(yintercept = 0, color= "darkorange") +
                  labs( title    = "Fitted versus Residuals",
                      x        = "Fitted",
                      y        = "Residuals")

grid.arrange(p1, p2, p3, ncol = 3)

# 11 | confidence interval
confint(model_fit, level = 0.98)

# 12 | visualisation 2
ggplot(data2, aes(x = high_GPA, y = univ_GPA )) +
  geom_point(aes(color="dodgerblue"))+
  theme(legend.position="none")+
  labs( title= "Math SAT Compared to Overall University GPA",
                  x = "Math SAT", y = "Overall University GPA")


ggplot(data2, aes(x = high_GPA, y = univ_GPA)) + geom_boxplot() +
    labs( title= "Math SAT Compared to Overall University GPA",
                  x = "Math SAT", y = "Overall University GPA")

# 13 | regression analysis 2
#We do another simple regression model with: Y = univ_GPA and X = high_GPA

model_fit2 <- lm(formula = univ_GPA ~ high_GPA, data = data2)
summary(model_fit2)

# 14 | visualization of linearity 2
library(patchwork) 

p4<-ggplot(model_fit2, aes(sample = rstandard(model_fit))) + 
    geom_qq() +  stat_qq_line()+ labs(
  title    = "Normality of residuals",
  x        = "Theoretical Quantiles",
  y        = "Sample Quantiles")

#residuals are creating automatically when a dataset is placed in lm().
#residual = observed value - predicted value, to access: data$residuals

p5<- ggplot(data2, aes(x = model_fit2$residuals)) +
    geom_histogram(aes(y = ..density..),bins = 8, fill = 'steelblue', color = 'black') +
    labs(title = 'Histogram of Residuals', x = 'Residuals', y = 'Frequency')+geom_density(lwd = 1.2, linetype = 2,colour = 2)

p6 <- ggplot(model_fit2, aes(.fitted, .resid)) + geom_point() + 
                  geom_hline(yintercept = 0, color= "darkorange") +
                  labs( title    = "Fitted versus Residuals",
                      x        = "Fitted",
                      y        = "Residuals")

grid.arrange(p4, p5, p6, ncol = 3)

# 15 | confidence interval 2
confint(model_fit2, level = 0.98)

# 16 | comparison of the two models
summary(model_fit)
summary(model_fit2)

# 17 | ggpairs
library(GGally) #To apply the function ggpairs

ggpairs(data2, columns = c("high_GPA", "math_SAT", "verb_SAT", "comp_GPA",  "univ_GPA" ))

# 18 | multiple linear regression
#We may apply a linear regression that concerns ever variable. in this case: Y = univ_GPA (the variable respondent), X1 = high_GPA, X2 = math_SAT, X3 = verb_SAT, X4 = comp_GPA.

mult_regression <- lm(formula = univ_GPA ~ high_GPA + math_SAT + verb_SAT + comp_GPA , data = data2)

summary(mult_regression) #give a summary of this simple regression model

# 19 | multiple confidence intervalles
confint(mult_regression, level = 0.95)

# 20 | stepAIC
library(MASS)

best_model <- stepAIC(mult_regression)

summary(best_model)

# 21 | comparing models
final_model <- lm(formula = univ_GPA ~ verb_SAT + comp_GPA, data = data2)

summary(final_model) #The best model from Part 3
summary(model_fit2) #The best model from Part 2
