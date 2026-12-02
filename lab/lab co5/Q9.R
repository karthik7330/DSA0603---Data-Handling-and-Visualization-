
data <- read.csv("Retail_India_Tableau_Practice_CO5_Sample_Orders.csv")

state_sales <- aggregate(Sales ~ State,
                         data = data,
                         sum)

state_sales <- state_sales[order(-state_sales$Sales), ]

top3 <- head(state_sales, 3)

print("Top 3 States")
print(top3)

top5 <- head(state_sales, 5)

print("Top 5 States")
print(top5)

total_sales <- sum(state_sales$Sales)

top3_share <- sum(top3$Sales) / total_sales * 100

print("Top 3 Sales Contribution (%)")
print(top3_share)

# Bar chart for Top 5 states
barplot(top5$Sales,
        names.arg = top5$State,
        col = "skyblue",
        main = "Top 5 States by Sales",
        xlab = "States",
        ylab = "Total Sales",
        las = 2)