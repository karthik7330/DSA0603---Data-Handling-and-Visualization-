# DSA06 – Data Handling and Visualization | CO5 Assignment
# R-based questions: Q1, Q3, Q4, Q5, Q6 and Q7
# Run sections separately. Required package: MASS (Q1 and Q3).

# Install once if needed:
# install.packages("MASS")

# ----------------------------- Q1(a) -----------------------------
# Parallel coordinates for iris and mosaic plot for Titanic
library(MASS)
data(iris)
parcoord(iris[, 1:4], col=as.numeric(iris$Species),
         lty=1, var.label=TRUE,
         main="Parallel Coordinates Plot of Iris")
legend("topright", legend=levels(iris$Species),
       col=1:3, lty=1, cex=0.8)

# Titanic: margin.table(Titanic, c(2,4)) gives Sex x Survived counts
tit <- margin.table(Titanic, c(2,4))
mosaicplot(tit, color=TRUE,
           main="Mosaic Plot: Sex and Survival",
           xlab="Sex", ylab="Survived")

# Q1(b): Petal variables generally separate species most clearly.
# Q1(c): Parallel coordinates are better for many observations and multiple variables;
# radar charts are more suitable for a small number of profiles.

# ----------------------------- Q3(a) -----------------------------
ms <- matrix(c(
  80,70,90,60,
  65,85,70,75,
  90,60,80,85,
  55,78,65,70,
  75,88,72,95,
  85,66,78,82
), nrow=6, byrow=TRUE,
dimnames=list(paste0("S",1:6),
              c("Maths","Physics","Chemistry","English")))

parcoord(ms, col=1:6, lty=1, var.label=TRUE,
         main="Parallel Coordinates: Student Marks")
legend("topright", legend=rownames(ms), col=1:6, lty=1, cex=0.8)

# Q3(b): total marks and highest/lowest
student_totals <- rowSums(ms)
print(student_totals)
cat("Highest total:", names(which.max(student_totals)), "\\n")
cat("Lowest total:", names(which.min(student_totals)), "\\n")

# Q3(c): scale each subject to 0-1 before plotting
ms_scaled <- apply(ms, 2, function(z) (z-min(z))/(max(z)-min(z)))
parcoord(ms_scaled, col=1:6, lty=1, var.label=TRUE,
         main="Parallel Coordinates: Scaled Marks")
legend("topright", legend=rownames(ms_scaled), col=1:6, lty=1, cex=0.8)

# ----------------------------- Q4(a) -----------------------------
skills <- c("Maths","Coding","Statistics","Communication","Design")
A <- c(8,6,9,5,7)
B <- c(6,8,7,9,5)

# Base-R radar chart for student A using polygon()
angles <- seq(0, 2*pi, length.out=length(skills)+1)[-length(skills)+1]
# safer explicit equally spaced angles, close polygon
theta <- seq(0, 2*pi, length.out=length(skills)+1)[-(length(skills)+1)]
radarA <- A/10
plot(0,0,type="n",xlim=c(-1.2,1.2),ylim=c(-1.2,1.2),
     axes=FALSE,xlab="",ylab="",asp=1,
     main="Radar Chart – Student A")
for (r in seq(0.2,1,by=0.2)) {
  polygon(r*cos(seq(0,2*pi,length.out=200)),
          r*sin(seq(0,2*pi,length.out=200)),
          border="grey75", col=NA)
}
for (i in seq_along(skills)) {
  segments(0,0,cos(theta[i]),sin(theta[i]),col="grey60")
  text(1.15*cos(theta[i]),1.15*sin(theta[i]),skills[i],cex=0.8)
}
xA <- radarA*cos(theta); yA <- radarA*sin(theta)
polygon(c(xA,xA[1]),c(yA,yA[1]),col=rgb(0.2,0.5,0.9,0.3),
        border="blue",lwd=2)
points(xA,yA,pch=19,col="blue")
cat("Total A:",sum(A)," Total B:",sum(B),"\\n")
cat("A strongest:",skills[which.max(A)]," weakest:",skills[which.min(A)],"\\n")
cat("B strongest:",skills[which.max(B)]," weakest:",skills[which.min(B)],"\\n")

# ----------------------------- Q5(a) -----------------------------
tab <- matrix(c(30,20,10,20,40,30), nrow=2, byrow=TRUE,
              dimnames=list(Gender=c("Male","Female"),
                            Choice=c("Low","Medium","High")))
mosaicplot(tab, color=TRUE,
           main="Mosaic Plot: Gender and Choice",
           xlab="Gender",ylab="Choice")
print(prop.table(tab,1))

# ----------------------------- Q6(a) -----------------------------
sp <- rbind(
  S1=c(40,45,50,58,66,80),
  S2=c(30,34,39,42,47,50),
  S3=c(55,52,50,49,47,44),
  S4=c(20,28,35,41,52,60),
  S5=c(45,47,46,48,47,49)
)
matplot(1:6, t(sp), type="l", lty=1,
        col=rep("grey70",5), lwd=2,
        xlab="Time Point",ylab="Value",
        main="Spaghetti Chart: S1 Highlighted")
lines(1:6,sp["S1",],col="red",lwd=3)
legend("topleft",legend=c("Other series","S1"),
       col=c("grey70","red"),lty=1,lwd=c(2,3))

change <- sp[,6]-sp[,1]
print(change)
cat("Largest increase:",names(which.max(change)),"\\n")

# ----------------------------- Q7(a) -----------------------------
df <- data.frame(city=c("A","B","C","D","E"),
                 value=c(32,55,18,40,27))
df_sorted <- df[order(df$value),]
barplot(height=df_sorted$value,
        names.arg=df_sorted$city,
        horiz=TRUE, las=1, col="skyblue",
        main="Cities Sorted by Value",xlab="Value")

d2 <- data.frame(g=rep(c("X","Y","Z"),each=3),
                 v=c(5,6,7,2,3,4,8,9,10))
boxplot(v ~ reorder(g,v,median),data=d2,
        col="lightgreen",
        main="Boxplot Ordered by Group Median",
        xlab="Group",ylab="Value")

# End of CO5 R assignment script
