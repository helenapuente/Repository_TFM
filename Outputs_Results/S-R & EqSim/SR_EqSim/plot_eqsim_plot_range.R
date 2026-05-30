library(ggplot2)
eqsim_plot_range_ger<-
function (sim, interval = 0.95, type = "median") 
{
  data.95 <- sim$rbp
#data <- hom_scenario1ricker$rbp
x.95 <- data.95[data.95$variable == "Landings", ]$Ftarget
y.95 <- data.95[data.95$variable == "Landings", ]$p50
x.lm <- loess(y.95 ~ x.95, span = 0.2)
lm.pred <- data.frame(x = seq(min(x.95), max(x.95), length = 1000),   y = rep(NA, 1000))
lm.pred$y <- predict(x.lm, newdata = lm.pred$x)
p<-ggplot(lm.pred,aes(x,y))+geom_line(color="red")
yield.p95 <- 0.95 * max(y.95, na.rm = TRUE)
p<-p +geom_hline (aes(yintercept=yield.p95), color="blue")  
Fmsymed <- lm.pred[which.max(lm.pred$y), ]$x
Fmsymed.landings <- lm.pred[which.max(lm.pred$y), ]$y
sim$Refs[, "medianMSY"] <- NA
sim$Refs["lanF", "medianMSY"] <- Fmsymed
sim$Refs["landings", "medianMSY"] <- Fmsymed.landings
p<-p+geom_point(x = sim$Refs["lanF", "medianMSY"], y = predict(x.lm, newdata = sim$Refs["lanF", "medianMSY"]), pch = 16,  col = "blue")   
lm.pred.95 <- lm.pred[lm.pred$y >= yield.p95, ]
fmsy.lower <- min(lm.pred.95$x)
fmsy.upper <- max(lm.pred.95$x)
p<-p + annotate("rect",xmin=fmsy.lower, xmax=fmsy.upper, ymin=0, ymax=Inf,  alpha=0.2, fill="blue") + geom_vline (aes(xintercept=sim$Refs["lanF", "medianMSY"]), color="blue")  +geom_vline (aes(xintercept=fmsy.lower), color="blue",linetype = "longdash")+geom_vline (aes(xintercept=fmsy.upper), color="blue",linetype = "longdash")

geom_text(aes(y = y + 0.05), position = position_dodge(0.9), vjust = 0)

p+ scale_fill_discrete(name = "F(msy)", labels= c(paste0("lower = ",  round(fmsy.lower, 3)), paste0("median = ", round(hom_scenario1ricker$Refs["lanF","medianMSY"], 3)), paste0("upper = ", round(fmsy.upper,3))))
geom_text(aes(x= .3, y=.25, label=paste("beta ==", "labs")), size = 4,   color = "grey50")
, data=dat, parse = T)
legend(x = "bottomright", bty = "n", cex = 1, title = "F(msy)",  title.col = "blue", legend = c(paste0("lower = ",  round(fmsy.lower, 3)), paste0("median = ", round(sim$Refs["lanF","medianMSY"], 3)), paste0("upper = ", round(fmsy.upper,3))))

fmsy.lower.median <- fmsy.lower
fmsy.upper.median <- fmsy.upper
landings.lower.median <- lm.pred.95[lm.pred.95$x == fmsy.lower.median,  ]$y
landings.upper.median <- lm.pred.95[lm.pred.95$x == fmsy.upper.median,  ]$y
f05 <- sim$Refs["catF", "F05"]
yield.f05 <- predict(x.lm, newdata = f05)
p<-p+geom_point(x = f05, y = yield.f05, pch = 16,  col = "green") 
yield.f05.95 <- 0.95 * yield.f05
p<-p +geom_hline (aes(yintercept=yield.f05.95), color="green")

lm.pred.f05.95 <- lm.pred[lm.pred$y >= yield.f05.95,  ]
f05.lower <- min(lm.pred.f05.95$x)
f05.upper <- max(lm.pred.f05.95$x)

p<-p + annotate("rect",xmin=f05.lower, xmax=f05.upper, ymin=0, ymax=Inf,  alpha=0.2, fill="green") + geom_vline (aes(xintercept=f05, color="green"))  +geom_vline (aes(xintercept=f05.lower, color="green"),linetype = "longdash")+geom_vline (aes(xintercept=f05.upper, color="green"),linetype = "longdash")

legend(x = "right", bty = "n", cex = 1, title = "F(5%)",   title.col = "green", legend = c(paste0("lower = ",   round(f05.lower, 3)), paste0("estimate = ", round(f05,  3)), paste0("upper = ", round(f05.upper, 3))))
return(invisible(NULL))