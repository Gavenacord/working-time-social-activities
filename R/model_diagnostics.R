# ECON 3318 | Group 6 | Working Time and Social Activities
# Recovered collaborative project code; not solely authored by the portfolio owner.
# Requires ATUS_TimeUse_Data_2.csv in the working directory (not supplied).
# Not executed or validated against the original dataset.

# Project milestone 4
ATUSData = read.csv("ATUS_TimeUse_Data_2.csv")

#convert categorical variables
ATUSData[["Gender"]] = factor(ATUSData[["Gender"]])
ATUSData[["Currently_Married"]] = factor(ATUSData[["Currently_Married"]])
ATUSData[["Exercises_Weekly"]] = factor(ATUSData[["Exercises_Weekly"]])
ATUSData[["Race"]] = factor(ATUSData[["Race"]], levels = 
                               c("Black", "Asian", "White",
                                 "Native American", "Multiracial"))
ATUSData[["Education"]] = factor(ATUSData[["Education"]],
                                  levels = c("Less than high school",
                                             "High school", "Some college",
                                             "Bachelors degree", "Graduate degree"))

# Estimate baseline multiple regression without interaction
reg_results = lm(Daily_Mins_Social_Activities ~ Daily_Mins_Working +
                    Hourly_Wage_Dollars + Gender + Age + Education +
                    Race + Currently_Married + Exercises_Weekly,
                  data = ATUSData)

summary(reg_results)

# RESET test (assumes no rows omitted by lm) 
predicted_values = fitted.values(reg_results)
predicted_sq = predicted_values^2
predicted_cubed = predicted_values^3
predicted_fourth = predicted_values^4

atus_reset = cbind(ATUSData, predicted_sq, predicted_cubed, predicted_fourth)

reset_model = lm(Daily_Mins_Social_Activities ~ Daily_Mins_Working + 
                   Hourly_Wage_Dollars + Gender + Age + Education + 
                   Race + Currently_Married + Exercises_Weekly + 
                   predicted_sq + predicted_cubed + predicted_fourth,
                 data = atus_reset)

#examine RESET results 
summary(reset_model)

#exclusion restriction test on 3 reset variables 
anova(reg_results, reset_model)

#get residuals and square them for breusch-pagan test
reg_residuals = residuals(reg_results)
reg_residuals_sq = reg_residuals^2

# Adding residuals to dataset (assumes no rows omitted by lm) 
ATUSData3 = cbind(ATUSData, reg_residuals, reg_residuals_sq)

#residuals vs daily minutes working visualization 
plot(ATUSData3[["Daily_Mins_Working"]], ATUSData3[["reg_residuals"]], 
     xlab = "Daily Minutes Working", ylab = "Residuals")
abline(h = 0)

#residuals vs hourly wage visualization 
plot(ATUSData3[["Hourly_Wage_Dollars"]], ATUSData3[["reg_residuals"]], 
     xlab = "Hourly Wage $", ylab = "Residuals")
abline(h = 0)

#residuals vs age 
plot(ATUSData3[["Age"]], ATUSData3[["reg_residuals"]], xlab = "Age", 
     ylab = "Residuals")
abline(h = 0)

# Breusch-Pagan auxiliary regression (joint F-test in summary output)
BP_Test_reg = lm(reg_residuals_sq ~ Daily_Mins_Working + 
                   Hourly_Wage_Dollars + Gender + Age + Education + Race + 
                   Currently_Married + Exercises_Weekly, data = ATUSData3)

#examine results 
summary(BP_Test_reg)
