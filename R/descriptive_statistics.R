# ECON 3318 | Group 6 | Working Time and Social Activities
# Recovered collaborative project code; not solely authored by the portfolio owner.
# Requires ATUS_TimeUse_Data_2.csv in the working directory (not supplied).
# Not executed or validated against the original dataset.

# Set the working directory to the folder containing the original CSV before running.

ATUS_TimeUse_Dataset = read.csv("ATUS_TimeUse_Data_2.csv")

View(ATUS_TimeUse_Dataset)

summary(ATUS_TimeUse_Dataset)

sd(ATUS_TimeUse_Dataset[["Age"]])
sd(ATUS_TimeUse_Dataset[["Weekly_Hours_Worked"]])
sd(ATUS_TimeUse_Dataset[["Hourly_Wage_Dollars"]])
sd(ATUS_TimeUse_Dataset[["Daily_Mins_Household_Care"]])
sd(ATUS_TimeUse_Dataset[["Daily_Mins_NonHousehold_Care"]])
sd(ATUS_TimeUse_Dataset[["Daily_Mins_Education"]])
sd(ATUS_TimeUse_Dataset[["Daily_Mins_Household_Activities"]])
sd(ATUS_TimeUse_Dataset[["Daily_Mins_Household_Services"]])
sd(ATUS_TimeUse_Dataset[["Daily_Mins_Personal_Care"]])
sd(ATUS_TimeUse_Dataset[["Daily_Mins_Professional_Care"]])
sd(ATUS_TimeUse_Dataset[["Daily_Mins_Shopping"]])
sd(ATUS_TimeUse_Dataset[["Daily_Mins_Religious_Services"]])
sd(ATUS_TimeUse_Dataset[["Daily_Mins_Social_Activities"]])
sd(ATUS_TimeUse_Dataset[["Daily_Mins_Exercise"]])
sd(ATUS_TimeUse_Dataset[["Daily_Mins_Traveling"]])
sd(ATUS_TimeUse_Dataset[["Daily_Mins_Volunteering"]])
sd(ATUS_TimeUse_Dataset[["Daily_Mins_Working"]])

cov(ATUS_TimeUse_Dataset[["Daily_Mins_Working"]] , ATUS_TimeUse_Dataset[["Daily_Mins_Social_Activities"]])

cor(ATUS_TimeUse_Dataset[["Daily_Mins_Working"]] , ATUS_TimeUse_Dataset[["Daily_Mins_Social_Activities"]])
