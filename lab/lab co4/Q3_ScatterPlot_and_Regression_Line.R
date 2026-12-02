hours <- c(1,2,3,4,5,6,7,8)

score <- c(35,42,50,55,63,68,76,81)

plot(hours, score,
     main="Hours vs Score",
     xlab="Study Hours",
     ylab="Score",
     col="blue",
     pch=19)

model <- lm(score ~ hours)

abline(model, col="red", lwd=2)

print(coef(model))