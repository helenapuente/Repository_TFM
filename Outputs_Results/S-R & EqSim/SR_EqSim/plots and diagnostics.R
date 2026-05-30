library(car)
library(plotrix)

#-----------------------------------------------------
# 1. Data exploration
#-----------------------------------------------------

# plot data
pdf("figs/1.SSB_R.pdf")
par(mfrow=c(1,2), cex.main = 1.8)
plot(rssb$r ~ rssb$ssb, xlab="SSB", ylab="recruit",
     xlim=c(0, max(rssb$ssb)), ylim=c(0, max(rssb$r)), main="SSB-R")
plot(rssb$r ~ rssb$ssb,type="l", xlab="SSB", ylab="recruit", main="SSB-R")
text(rssb$ssb, rssb$r, rssb$year, cex=0.7)
dev.off()

# plot with 95% CI 
pdf("figs/2.SSB_R 95CI.pdf")
plotCI(rssb$ssb, rssb$r, ui=rssb$r + (1.96*rssb$r.sd),
       li=rssb$r - (1.96*rssb$r.sd), err="y", ylab="recruit", xlab="SSB",
       cex=0.9, xlim=c(0, max(rssb$ssb) + 2*max(rssb$ssb.sd)), 
       ylim=c(0, max(rssb$r) + 2*max(rssb$r.sd)), main="SSB-R with 95%CI", lwd=0.1, lty=3)
plotCI(rssb$ssb, rssb$r, ui=rssb$ssb + (1.96*rssb$ssb.sd), li=rssb$ssb - (1.96*rssb$ssb.sd), 
       err="x", add=TRUE, lwd=0.1, lty=3)
dev.off()

# boxplot
# identify outliers/extreme observation
pdf("figs/3.SR boxplots.pdf")
par(mfrow=c(1,2), cex.main = 1.8)
Boxplot(rssb$r, labels=year, id.method="y", main="recruit", ylab="")
Boxplot(rssb$ssb, labels=year, id.method="y", main="SSB", ylab="")
dev.off()

#-----------------------------------------------------
# 2. Plot weighted S-R relationships
#-----------------------------------------------------
# Ricker 
pdf("figs/4.Ricker.pdf")
x <- seq(0, max(rssb$ssb), length.out=200) # SSB points for prediction
plot(x, srRicker.a * x * exp(x * -srRicker.b), type="l",xlim=c(0, max(rssb$ssb)),
     ylim=c(0,max(rssb$r)), xlab="SSB", ylab="recruit", main="Ricker")
points(rssb$ssb, rssb$r)
dev.off()     
                   
# Hockey-stick
pdf("figs/5.Hockey.pdf")
plot(rssb$ssb, rssb$r, xlim=c(0,max(rssb$ssb)), ylim=c(0,max(rssb$r)), 
     xlab="SSB", ylab="recruit", main="Hockey-Stick")
segments(0, 0, srHockey.b, srHockey.b * srHockey.a, lwd=1)
segments(srHockey.b, srHockey.b * srHockey.a, max(rssb$ssb), srHockey.b * srHockey.a, lwd=1)
abline(v = srHockey.b, lty=3) 
text(srHockey.b,0, labels=round(srHockey.b,2))
dev.off() 

# Beverton-Holt 
pdf("figs/6.BevHolt.pdf")
plot(x, (srBevholt.a * x) / (srBevholt.b + x), type="l",xlim=c(0, max(rssb$ssb)), 
     ylim=c(0,max(rssb$r)), xlab="SSB", ylab="recruit", main="Beverton-Holt")
points(rssb$ssb, rssb$r)
dev.off() 
## (no convergence!)

# Beverton-Holt from steepness
pdf("figs/7.BevHolt_steep.pdf")
plot(x, (srBevholt.a * x) / (srBevholt.b + x), type="l",xlim=c(0, max(rssb$ssb)), 
     ylim=c(0,max(rssb$r)), xlab="SSB", ylab="recruit", main="Beverton-Holt")
points(rssb$ssb, rssb$r)
dev.off() 

## - Residual analysis
srResid <- function (model) {
   par(mfrow=c(2,2))
   plot(resid(model)/sd(resid(model)),main="Standardized residuals")
   hist(resid(model), main="Histogram of residuals")
   qqnorm(resid(model))
   qqline(resid(model))
   acf(resid(model),main="Autocorrelation")
}
pdf("figs/Ricker_residuals.pdf")
# example with Ricker fit
srResid(srRicker)
dev.off()

#-----------------------------------------------------
# 3.  weighted S-R Fits 
#-----------------------------------------------------
#all models parameters
sr.all
write.csv(sr.all,"outputs/SRmodels.parameters.csv")

# all weighted models plot
pdf("figs/8.SR fits.pdf")
plot(x, srRicker.a * x * exp(x * -srRicker.b), type="l", xlim=c(0, max(rssb$ssb)),
     ylim=c(0,max(rssb$r)),xlab="SSB", ylab="recruit", main="SR fits(SSB weighted)",
     col="blue")
points(rssb$ssb, rssb$r)
lines(x, (srBevholt.a * x) / (srBevholt.b +x), col="red")
segments(0, 0, srHockey.b, srHockey.b * srHockey.a, lwd=1,col="green")
segments(srHockey.b, srHockey.b * srHockey.a, max(rssb$ssb), srHockey.b * srHockey.a, lwd=1,col="green")
legend(380,13000, c("Ricker","Bevholt","Hockey"), col=c("blue","red","green")
       ,bty = "n",cex=0.7, lty=c(1,1,1))
dev.off()

# EqSim all models plot 
pdf("figs/9.Eqsim SR fits.pdf")
eqsr_plot(eqsr_Buckland)
dev.off()

#-----------------------------------------------------
# 4. Combined weighted S-R Fits and BRP큦
#-----------------------------------------------------
pdf("figs/10.SR fits_BRP.pdf")
plot(x, comb.srRicker.a * x * exp(x * -comb.srRicker.b), type="l", xlim=c(0, max(rssb$ssb)),
     ylim=c(0,max(rssb$r)), xlab="SSB", ylab="recruit", main="SR fits(combined weights) and BRP큦",
     col="blue")
points(rssb$ssb, rssb$r)
lines(x,(comb.srBevholt.a * x) / (comb.srBevholt.b +x), col="red")
segments(0, 0, comb.srHockey.b, comb.srHockey.b * comb.srHockey.a, lwd=1,col="green")
segments(comb.srHockey.b, comb.srHockey.b * comb.srHockey.a, max(rssb$ssb), 
         comb.srHockey.b * comb.srHockey.a, lwd=1,col="green")
legend(380,13000, c("Ricker","Bevholt","Hockey"), col=c("blue","red","green")
       ,bty = "n",cex=0.7, lty=c(1,1,1))
## user Set BRP큦
# example with BRP큦 from ADAPI
Btrigger= 342
Bmsy = 427
Blim = 128
abline(v = Btrigger,lty=3)
text(Btrigger,0, labels="Btrig(adapi)", cex=0.6)
abline(v = Bmsy, lty=3)
text(Bmsy,0, labels="Bmsy*(adapi)", cex=0.6)
abline(v = Blim, lty=3)
text(Blim,0, labels="Blim(adapi)", cex=0.6)
dev.off()
