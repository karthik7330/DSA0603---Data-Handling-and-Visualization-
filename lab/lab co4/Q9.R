edges <- data.frame(
  from=c("A","A","B","C","D","A"),
  to=c("B","C","D","E","F","F")
)

nodes <- c("A","B","C","D","E","F")

pos <- 1:6

plot(pos, rep(0,6),
     type="n",
     xlim=c(0,7),
     ylim=c(0,4),
     xaxt="n",
     yaxt="n",
     xlab="Nodes",
     ylab="",
     main="Arc Diagram")

for(i in 1:nrow(edges))
{
  a <- match(edges$from[i],nodes)
  b <- match(edges$to[i],nodes)
  
  x <- seq(pos[a],pos[b],length=100)
  
  y <- abs(pos[b]-pos[a]) *
    sin(pi*(x-pos[a])/(pos[b]-pos[a]))
  
  lines(x,y,col="blue",lwd=2)
}

points(pos,rep(0,6),
       pch=19,
       col="red",
       cex=1.5)

text(pos,rep(-0.3,6),
     labels=nodes)


degree <- table(factor(
  c(edges$from,edges$to),
  levels=nodes
))

print(degree)