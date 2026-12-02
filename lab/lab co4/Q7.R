st <- rbind(
  A = c(10,12,14,15,16,18),
  B = c(8,9,10,11,12,13),
  C = c(5,5,6,7,8,9)
)

months <- 1:6

upper <- apply(st, 2, cumsum)

plot(months, upper[3,],
     type="n",
     ylim=c(0,max(upper)),
     main="Stacked Area Chart",
     xlab="Months",
     ylab="Values")

cols <- c("skyblue","orange","lightgreen")

for(i in 1:3)
{
  lower <- if(i==1) rep(0,6) else upper[i-1,]
  
  polygon(c(months,rev(months)),
          c(upper[i,],rev(lower)),
          col=cols[i],
          border="black")
}

legend("topleft",
       legend=rownames(st),
       fill=cols)

total <- colSums(st)

share <- st["A",]/total*100

print(total)
print(share)