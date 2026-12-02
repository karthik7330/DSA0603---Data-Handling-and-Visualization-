city <- c("Chennai","Madurai","Salem","Trichy")

income <- c(450,300,280,260)

literacy <- c(90,82,80,84)

pop <- c(11,3,1.7,1.1)

symbols(income, literacy,
        circles=sqrt(pop),
        inches=0.5,
        bg="skyblue",
        fg="blue",
        xlab="Income",
        ylab="Literacy",
        main="Bubble Chart of Cities")

text(income, literacy,
     labels=city,
     pos=3)