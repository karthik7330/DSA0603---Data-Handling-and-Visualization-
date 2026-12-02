# Load dataset
data <- read.csv("Retail_India_Tableau_Practice_CO5_Sample_Orders.csv")

# Convert Order Date into date format
data$Order.Date <- as.Date(data$Order.Date)

# Extract year
data$Year <- format(data$Order.Date, "%Y")

# Calculate yearly sales
yearly_sales <- aggregate(Sales ~ Year,
                          data = data,
                          sum)

print("Yearly Sales")
print(yearly_sales)

# Calculate yearly profit ratio
yearly_profit <- aggregate(Profit ~ Year,
                           data = data,
                           sum)

yearly_ratio <- merge(yearly_sales,
                      yearly_profit,
                      by = "Year")

yearly_ratio$Profit_Ratio <-
  yearly_ratio$Profit / yearly_ratio$Sales

print("Yearly Profit Ratio")
print(yearly_ratio)

barplot(yearly_sales$Sales,
        names.arg = yearly_sales$Year,
        col = "lightblue",
        main = "Yearly Sales Analysis",
        xlab = "Year",
        ylab = "Total Sales")

region_sales <- aggregate(cbind(Sales, Profit) ~ Region,
                          data = data,
                          sum)

# Calculate regional profit ratio
region_sales$Profit_Ratio <-
  region_sales$Profit / region_sales$Sales

print("Region-wise Profit Ratio")
print(region_sales)

# Regional profit ratio chart
barplot(region_sales$Profit_Ratio,
        names.arg = region_sales$Region,
        col = "lightgreen",
        main = "Region-wise Profit Ratio",
        xlab = "Region",
        ylab = "Profit Ratio")

# Identify highest profit ratio region
best_region <- region_sales[
  which.max(region_sales$Profit_Ratio), ]

print("Best Performing Region")
print(best_region)