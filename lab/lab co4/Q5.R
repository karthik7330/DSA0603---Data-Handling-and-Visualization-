ma3 <- stats::filter(s, rep(1/3,3))

ma6 <- stats::filter(s, rep(1/6,6))

plot(s, type="l",
     col="black",
     main="Comparison of Moving Averages",
     xlab="Month",
     ylab="Sales")

lines(ma3, col="red", lwd=2)

lines(ma6, col="blue", lwd=2)

legend("topleft",
       legend=c("Sales","3-Month MA","6-Month MA"),
       col=c("black","red","blue"),
       lty=1)