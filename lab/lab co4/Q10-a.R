library(readxl)
library(ggplot2)
library(dplyr)

data <- read_excel(
  "C:/Users/valli/Downloads/data handling/lab/lab/lab co4/Retail_India_Tableau_Practice_Sample.xlsx",
  sheet="Orders"
)

print(data)
ggplot(data,
       aes(x=Sales,
           y=Profit,
           color=`Product Sub-Category`)) +
  geom_point(size=3) +
  geom_smooth(method="lm",
              se=FALSE,
              color="red") +
  labs(title="Sales vs Profit by Sub-Category",
       x="Sales",
       y="Profit",
       color="Sub-Category") +
  theme_minimal()

#-----------B----------
ggplot(data,
       aes(x=Sales,
           y=Profit,
           color=`Product Sub-Category`)) +
  geom_point(size=3) +
  labs(title="Identifying Outliers",
       x="Sales",
       y="Profit") +
  theme_minimal()

#---------------C-------
model <- lm(Profit ~ Sales, data=data)

summary(model)

cor(data$Sales,
    data$Profit,
    use="complete.obs")