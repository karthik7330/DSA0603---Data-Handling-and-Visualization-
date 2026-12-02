data(mtcars)

symbols(mtcars$wt, mtcars$mpg,
        circles=mtcars$hp/100,
        inches=0.3,
        bg="skyblue",
        fg="blue",
        main="Bubble Chart of Cars",
        xlab="Weight",
        ylab="Mileage (MPG)")

correlation <- cor(mtcars$wt, mtcars$hp)

print(correlation)