data(mtcars)

plot(mtcars$wt, mtcars$mpg,
     main="MPG vs Weight",
     xlab="Weight",
     ylab="Mileage (MPG)",
     col="blue",
     pch=19)

model <- lm(mpg ~ wt, data=mtcars)

abline(model, col="red", lwd=2)

correlation <- cor(mtcars$wt, mtcars$mpg)

print(correlation)