rm(list=ls())
data<-read.csv("stock summary2015.csv")
# Data file with variables:
# year	
# recruit -> (in millions)
# recruit_up95 -> (R upper CI)
# recruit_lo95 -> (R lower CI)
# SSB -> (in thousand tonnes)
# SSB_up95 -> (SSB upper CI)
# SSB_lo95 -> (SSB lower CI)
# Landings	-> (in tonnes)
# F2-10 -> 	(mean F ages 2 - 10)
# F2-10_up95 -> (F upper CI)
# F2-10_lo95 ->  (F lower CI)

library(segmented)
library(FSA)
library(nlstools)
#library(FLCore)
library(plotrix)
library(car)
library(PBSmodelling)

   ## -- create scaled weight vector from model sd -- ##
#####################################################
mod <- readList("For_R.dat") # read amish output file
SSB <- mod$SSB[12:34,][,2]*2
R <- mod$R[,2]
SSB.sd <- mod$SSB[12:34,][,3] # extract SSB sd 
recruit.sd <- mod$R[,3] # extract Recruit sd 
SSB.weight <- (1/SSB.sd^2) / sum((1/SSB.sd^2)) # SSB weighting (variance) scaled to 1
recruit.weight <- (1/recruit.sd^2) / sum((1/recruit.sd^2)) # recruit weighting scaled to 1
data <- as.data.frame(cbind(year=mod$R[,1], SSB, R, SSB.sd, recruit.sd, SSB.weight, recruit.weight))
rm(SSB, R, SSB.sd, recruit.sd, SSB.weight, recruit.weight)

 ssb_user<-data[,2]


##################################################################################
## ---                 1 - Data exploration                               --- ####
##################################################################################
attach(data)

############# paiplot #############
###################################
png(filename = "pairplot.png",type = c("cairo"))
panel.cor <- function(x, y, digits=2, prefix="", cex.cor)
{
  usr <- par("usr"); on.exit(par(usr))
  par(usr = c(0, 1, 0, 1))
  r <- cor(x, y)
  txt <- format(c(r, 0.123456789), digits=digits)[1]
  txt <- paste(prefix, txt, sep="")
  if(missing(cex.cor)) cex <- 0.8/strwidth(txt)
  text(0.5, 0.5, txt, cex = cex * r)
}
pairs(data[, c(1,5,2,8,9)], lower.panel=panel.smooth, upper.panel=panel.cor)
dev.off()

png(filename = "boxplot.png",type = c("cairo"))
par(mfrow=c(1,3), cex.main = 1.8)
Boxplot(recruit, labels=year, id.method="y", main="recruit")
Boxplot(log(recruit), labels=year, id.method="y", main="log recruit")
Boxplot(SSB, labels=year, id.method="y", main="SSB")
dev.off()

####### SSB vs Recruit e R/SSB ######
#####################################
png(filename = "SSB_R.png",type = c("cairo"))
par(mfrow=c(1,3), cex.main = 1.8)
plot(recruit~SSB, xlab="SSB", ylab="recruit",
     xlim=c(0, max(SSB)), ylim=c(0, max(recruit)), main="SSB-R")
plot(recruit~SSB, data=data, type="l", xlab="SSB", ylab="recruit", main="SSB-R")
text(data$SSB, data$recruit, data$year, cex=0.9)
## -- Recruit per spawners
data$RS<-recruit/SSB
plot(data$RS~year, data=data, lwd=1, xlab="YEAR", ylab="Recruits per Spawner",
     ylim=c(0, max(RS)), main="R/SSB", type="b")
dev.off()

## -- plot with error bars -- ##
################################
png(filename = "SSB_R SD.png")
plotCI(SSB, recruit, ui=recruit_up95,
       li=recruit_lo95, err="y", ylab="recruit(millions)", xlab="SSB(000´t.)", cex=0.9,
       xlim=c(0, max(SSB)*1.7), ylim=c(0, max(recruit)*1.7), main="SSB-R with SD", lwd=0.1, lty=3)
plotCI(SSB, recruit, ui=SSB_up95, li=SSB_lo95, err="x", add=TRUE, lwd=0.1, lty=3)
dev.off()

## -- Análise geométrica -- ##
##############################
# peso único a cada observação i ->var^2recruit,i *sin + var^2SSB,i*cosine = var^2total ponderada,i
png(filename = "SSB_R angular.png")
plot(recruit~SSB, data=data, xlab="SSB", ylab="recruit", cex=0.9,
     xlim=c(0,max(SSB)*1.7), ylim=c(0,max(recruit)*1.7), main="Angular analysis")
segments(SSB_lo95, recruit_lo95, SSB_up95, recruit_up95)
dev.off()
## to be continued...

##################################################################################
## ---                 2 - Modelação S-R                                  --- ####
##################################################################################
## -- built-in functions srStarts(FSA) ; srFuns(FSA) -- ## 
## -- starting a b values from linearized form of ricker and BH -- ##
svRicker <- srStarts(recruit~SSB, data=data, type="Ricker")
svBH <- srStarts(recruit~SSB, data=data, type="BevertonHolt")

svR <- list(a=svRicker$a, b=svRicker$b)
svBH <- list(a=svBH$a, b=svBH$b)      #negative values!

## -- dynamic plot -> visual starting values
#srStarts(recruit~SSB, data=data, type="Ricker", dynamicPlot=TRUE) # evidence to remove extreme observations!
#srStarts(recruit~SSB, data=data, type="BevertonHolt", dynamicPlot=TRUE) # evidence for no fit

########################################
########### -- Ricker -- ###############
########################################

## -- FIT ALL DATA-- ##
#######################
ricker <- srFuns("Ricker")
svR <- list(a=svRicker$a, b=svRicker$b)
srRicker <- nls(recruit~ricker(SSB,a,b), data=data, start=svR) # model all data

srRicker_lm <- lm(log(recruit)~log(a*SSB)-b*SSB,data=data) # model all data
log(a*SSB)-b*SSB
#-------output-----------
a         b 
1.303e+03 1.257e-02 
residual sum-of-squares: 1.31e+08
#------------------

## -- Bootstrap -> parameters CI -- ##
bootRicker <- nlsBoot(srRicker, niter = 1000)
cbind(estimates=coef(srRicker), confint(bootRicker))
#-------output-----------
estimates       95% LCI       95% UCI
a 1.303416e+03  84.681721999  2.650076e+04
b 1.256809e-02  0.005073014   2.075795e-02
#------------------

## -- FIT REMOVE EXTREME (96,11,12) -- ##
#########################################
outliers <- as.vector(Boxplot(recruit, id.method="y", main="recruit"))
data_out <- data[-outliers,]

srRicker_out <- nls(recruit~ricker(SSB,a,b), data=data_out, start=svR) 
srRicker_out
#-------output-----------
a          b 
53.865462  0.004753 
residual sum-of-squares: 14542235
#------------------

## -- Bootstrap -> parameters CI -- ##
bootRicker_out <- nlsBoot(srRicker_out, niter = 1000)          
cbind(estimates=coef(srRicker_out), confint(bootRicker_out)) 
#-----output---------
estimates       95% LCI       95% UCI
a 53.865461550  14.065707588  1.840931e+02
b  0.004753407  0.001211465   7.995441e-03
#------------------

## -- Plot Ricker with 95% CI -> ALL DATA vs DATA-outliers -- ##
################################################################

## -- Ricker DATA-outliers -- ##
png(filename = "ricker.png")
x <- seq(0,max(SSB), length.out=200) # SSB points for prediction
pR_out <- ricker(x, a=coef(srRicker_out))
LCI <- UCI <- numeric(length(x))
for(i in 1:length(x))              # CIs for mean R at each S
{ 
tmp <- apply(bootRicker_out$coefboot, MARGIN=1, FUN=ricker, S=x[i])
LCI[i] <- quantile(tmp,0.025)
UCI[i] <- quantile(tmp,0.975) 
}
ylmts <- range(c(pR_out, LCI, UCI, data_out$recruit))
xlmts <- range(c(x,max(SSB)))
par(mfrow=c(1,2), cex.main = 1.8)
plot(recruit~SSB, data=data_out, xlim=xlmts, ylim=ylmts, col="white",
ylab="Recruits", xlab="SSB", type="n", main="Ricker - outliers")
polygon(c(x,rev(x)), c(LCI,rev(UCI)), col="gray", border=NA)
points(recruit~SSB, data=data_out)
lines(pR_out~x,lwd=2)

## -- Ricker ALL DATA -- ##
pR <- ricker(x, a=coef(srRicker))
LCI <- UCI <- numeric(length(x))
for(i in 1:length(x))              # CIs for mean R at each S
{  tmp <- apply(bootRicker$coefboot, MARGIN=1, FUN=ricker, S=x[i])
  LCI[i] <- quantile(tmp,0.025)
  UCI[i] <- quantile(tmp,0.975) }
ylmts <- range(c(pR, LCI, UCI, data$recruit))
xlmts <- range(c(x, max(SSB)))
plot(recruit~SSB, data=data, xlim=xlmts, ylim=ylmts, col="white",
     ylab="Recruits", xlab="SSB",type="n", main="Ricker all data")
polygon(c(x,rev(x)), c(LCI,rev(UCI)), col="gray", border=NA)
points(recruit~SSB, data=data)
lines(pR~x, lwd=2)
dev.off()
####################################
######### -- BEVERTON-HOLT -- ######
####################################
svBH <- srStarts(recruit~SSB, data=data, type="BevertonHolt")
svBH # negative values
svBH_out <- srStarts(recruit~SSB, data=data_out, type="BevertonHolt")
svBH_out # negative values
                                      
#srStarts(recruit~SSB, data=data, type="BevertonHolt", dynamicPlot=TRUE) # nope
#svBH <- list(a=svBH$a, b=svBH$b) 
#beverton <- srFuns("BevertonHolt") 
#srBeverton <- nls(recruit~beverton(SSB,a,b), data=data, start=svBH)
                      
########################################
########### -- Segmented -- ############
########################################
lm_seg <- lm(recruit~0+SSB, data=data)
srHockey <- segmented(lm_seg, seg.Z = ~SSB, psi=mean(SSB))
summary(srHockey)
srHockey$psi #breakpoint
slope(srHockey)

#lm_seg_out <- lm(recruit~SSB, data=data_out)
#srHockey <- segmented(lm_seg_out, seg.Z = ~SSB, psi=mean(SSB))
## Error in segmented with data_outliers -> no breakpoint!

## -- Plot segmented -- ##
##########################
plot(SSB,recruit,xlim=c(0,max(SSB)), ylim=c(0,max(recruit)), xlab="SSB", ylab=
       "Recruits", type="p")
plot(srHockey, add=T)
Rbreak = slope(srHockey)$SSB[1]*srHockey$psi[2] # Recruitment breakpoint

## -- Plot segmented as HCR -- ##
#################################
png(filename = "Segmented_HCR.png",type = c("cairo"))
plot(SSB, recruit, xlim=c(0,max(SSB)), ylim=c(0,max(recruit)), xlab="SSB", ylab="Recruits")
Rbreak = slope(srHockey)$SSB[1] * srHockey$psi[2]
segments(0, 0, srHockey$psi[2], Rbreak, lwd=1)
segments(srHockey$psi[2], Rbreak, max(SSB), Rbreak, lwd=1)
Bpa = srHockey$psi[2]
Bloss = min(SSB)
Blim = Bpa/1.4
abline(v = Bpa, lty=3) 
text(Bpa, 1500, labels="Bpa(343)", cex=0.6)
abline(v = Bloss, lty=3) 
text(Bloss, 1000, labels="Bloss(327)", cex=0.6)
abline(v = Blim, lty=3) 
text(Blim, 10, labels="Blim (245)", cex=0.6)

## -- add ADAPI BRP-- ##
abline(v = 342,lty=3)
text(342,0, labels="Btrig(adapi)", cex=0.6)
abline(v = 427, lty=3)
text(427,0, labels="Bmsy*(adapi)", cex=0.6)
abline(v = 128.250, lty=3)
text(128.250,0, labels="Blim(adapi)", cex=0.6)
dev.off()
################################################
########### -- weighted models -- ##############
################################################ 

## -- create scaled weight vector from model sd -- ##
#####################################################
mod <- readList("For_R.dat") # read amish output file
SSB.sd <- mod$SSB[12:34,][,3] # extract SSB sd 
recruit.sd <- mod$R[,3] # extract Recruit sd 
SSB.weight <- (1/SSB.sd^2) / sum((1/SSB.sd^2)) # SSB weighting (variance) scaled to 1
recruit.weight <- (1/recruit.sd^2) / sum((1/recruit.sd^2)) # recruit weighting scaled to 1
# - bind all vectors
weights <- as.data.frame(cbind(year=data$year, SSB.sd, recruit.sd, SSB.weight, recruit.weight))
rm(SSB.sd, recruit.sd, SSB.weight, recruit.weight)
## -- CV in %
min(mod$SSB[12:35,3]/mod$SSB[12:35,2]*100)
#...

## -- Weighted Ricker -- ##
###########################
w.srRicker <- nls(recruit~ricker(SSB,a,b), data=data, start=svR,weights = weights$SSB.weight) # model all data
w.srRicker_out <- nls(recruit~ricker(SSB,a,b), data=data_out, start=svR, weights = weights$SSB.weight[-outliers]) # model "outliers" out

## -- Weighted Beverton-Holt  -- ##
###################################
beverton <- srFuns("BevertonHolt")                                                  
svBH <- list(a=svBH$a, b=svBH$b)  
#w.srBeverton <- nls(recruit~beverton(SSB,a,b),data=data,start=svBH,weights = weights$SSB.weight) # model all data
#w.srBeverton_out <- nls(recruit~beverton(SSB,a,b),data=data_out,start=svBH,weights = weights$SSB.weight[-outliers]) # model "outliers" out     

## -- Weighted Segmented -- ##
##############################
aux_w <- weights$SSB.weight
w.lm_seg <- lm(recruit~0+SSB, data=data, weights = aux_w)
w.srHockey <- segmented(w.lm_seg, seg.Z = ~SSB, psi=mean(SSB), w = aux_w)
summary(w.srHockey)
w.srHockey$psi #breakpoint
slope(w.srHockey)


###############################################################
########### -- Models comparisons and checks  -- ##############
###############################################################
## -- estimates and statistics
summary(srRicker)
summary(srRicker_out)
summary(w.srRicker)
summary(w.srRicker_out)
summary(srHockey)
summary(w.srHockey)

## -- Residuals 
Ricker.res <- nlsResiduals(srRicker)
plot(Ricker.res)
par(mfrow=c(1,3))
plot(Ricker.res, 3) # sqrt absolute normed
plot(Ricker.res, 5) # histogram
acf(Ricker.res$resi4[,1]) # ACF residuals
# Shapiro-Wilk test -> p=0.05 cut off for normality(conservative); high p-value prefered
test.nlsResiduals(Ricker.res) 

#other models...
plot(nlsResiduals(srRicker_out))
plot(nlsResiduals(w.srRicker))
plot(nlsResiduals(w.srRicker_out))

## -- Segmented
resid(srHockey)
par(mfrow=c(2,2))
plot(density(resid(srHockey)))
plot(resid(srHockey)~srHockey$fit)
qqnorm(resid(srHockey))
qqline(resid(srHockey))
acf(resid(srHockey))

## -- Segmented with weights
resid(w.srHockey)
par(mfrow=c(2,2))
plot(density(resid(w.srHockey)))
plot(resid(w.srHockey)~w.srHockey$fit)
qqnorm(resid(w.srHockey))
qqline(resid(w.srHockey))
acf(resid(w.srHockey))


################################################
########### -- BEVERTON-HOLT STEEPNESS -- ######
################################################
# spr0 - Stock reproductive potential per recruit at F = 0  
# ssbpurec - The method calculates SSB per recruit at zero fishing mortality
# spr0(hom_south) [1] 0.06996129 
# ssbpurec(hom_south) [1] 0.16703
# ssbpurec(hom_south, start=1992, end=2013) [1] 0.18609
# as.numeric(quantile(c(SSB/recruit), prob = 0.9, na.rm = TRUE))
## -- FLCORE methods (CHECK!?) -- ##

## -- Compute a,b from steepness -- ##
######################################
spr0=0.16703
a = max(recruit) # a = Rmax
steep <- c(0.5,0.6,0.7,0.75,0.8,0.9) # H´s
b = a*spr0*(1.0 /steep - 1.0)/4.0 # b = a*SPR0*(1.0 /steepness - 1.0)/4.0        

## -- Plot B-H at several steepness -- ##
#########################################
png(filename = "BH_steep3.png",type = c("cairo"))
clrs <- c("black","gray50","gray80","green","red","blue","orange")
S <- seq(0.1,600, length.out=199)
R <- matrix(nrow=length(S), ncol=length(b))
for (i in 1:length(b)) {R[,i] <- (a*S)/(b[i]+S)}
plot(R[,1]~S, type="n", lwd=2, xlab="SSB(000´t.)", ylab="Recruits (millions)",
     xlim=c(0,600), ylim=c(0,12000),
     main="h ={0.5,0.6,0.7,0.75(Myers),0.8,0.9}")
lines(R[,1]~S, lwd=1, col=clrs[4])
lines(R[,2]~S, lwd=1, col=clrs[2])
lines(R[,3]~S, lwd=1, col=clrs[3])
lines(R[,4]~S, lwd=1, lty=2, col=clrs[1])
lines(R[,5]~S, lwd=2, col=clrs[5])
lines(R[,6]~S, lwd=1, col=clrs[6])
points(recruit~SSB,data=data)
#text(data$SSB,data$recruit,data$year,cex=.7)

## --- ADD Replacement line to B-H -- ##
########################################
# the slope of the replacement line = 1/SSBPR (f)
abline(0,b=1/(spr0*0.30), col="black")
abline(0,b=1/(spr0*0.35), col="cyan") 
abline(0,b=1/(spr0*0.40), col="yellow") 

legend(max(SSB), min(recruit)*2, c("F30","F35","F40"),
       lty=c(1,1,1), col=c("black","cyan","yellow"), bty = "n", cex=1.005)
dev.off()

