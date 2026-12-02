set.seed(123)

x <- rnorm(5000)
y <- x + rnorm(5000)

plot(x, y,
     col=rgb(0,0,1,0.2),
     pch=19,
     main="Transparent Scatter Plot",
     xlab="X",
     ylab="Y")

smoothScatter(x, y,
              main="Smooth Scatter Plot",
              xlab="X",
              ylab="Y")


library(ggplot2)

data <- data.frame(x=x, y=y)

ggplot(data, aes(x=x, y=y)) +
  stat_density_2d(
    aes(fill=after_stat(level)),
    geom="polygon"
  ) +
  scale_fill_viridis_c() +
  labs(title="2-D Density Plot",
       x="X",
       y="Y",
       fill="Density")