# ECON 3318 | Group 6 | Working Time and Social Activities
# Recovered collaborative project code; not solely authored by the portfolio owner.
# Requires ATUS_TimeUse_Data_2.csv in the working directory (not supplied).
# Not executed or validated against the original dataset.

#Project milestone 3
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

#estimate multiple regression with interaction
reg_results3 = lm(Daily_Mins_Social_Activities ~ Daily_Mins_Working *
                    Hourly_Wage_Dollars + Gender + Age + Education +
                    Race + Currently_Married + Exercises_Weekly,
                  data = ATUSData)

summary(reg_results3)
