year <- 2019:2024

price <- c(10,11,12,13,14,15)

qty <- c(100,96,90,83,75,70)

plot(price, qty,
     type="n",
     main="Connected Scatter Plot",
     xlab="Price",
     ylab="Quantity")

points(price, qty,
       pch=19,
       col="blue")

text(price, qty,
     labels=year,
     pos=3)

for(i in 1:5)
{
  arrows(price[i], qty[i],
         price[i+1], qty[i+1],
         col="red",
         length=0.1)
}
correlation <- cor(price, qty)

print(correlation)