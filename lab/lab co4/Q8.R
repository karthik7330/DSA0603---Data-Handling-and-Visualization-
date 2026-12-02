library(maps)

data(state)

pop <- state.x77[,"Population"]

names(pop) <- rownames(state.x77)

map("state",
    fill=TRUE,
    col="lightyellow",
    main="Population of US States")

symbols(state.center$x,
        state.center$y,
        circles=sqrt(pop),
        inches=0.15,
        add=TRUE,
        bg="red",
        fg="black")