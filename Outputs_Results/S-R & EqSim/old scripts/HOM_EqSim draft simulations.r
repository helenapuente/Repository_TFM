rm(list=ls())
library(devtools)
library(FLCore)
library(msy)
library(ggplot2) #testing
#library(FSA)
library(xtable)

####################################################################
####----Create FLStock object for southern Horse mackerel ---- #####
####################################################################
## -- SLOTS FLRobject:
# Slot "catch" - total catch
# Slot "catch.n" - total catch by age
# Slot "catch.wt" - catch weight by age
# Slot "discards" - total discards
# Slot "discards.n" -discards by age
# Slot "discards.wt" - discards weight by age
# Slot "landings" - total landings
# Slot "landings.n" - landings by year
# Slot "landings.wt" - discards weight by age
# Slot "stock - total stock weight
# Slot "stock.n" - stock numbers by age
# Slot "stock.wt" - stock weight by age
# Slot "m":  natural mortality check??
# Slot "mat":  maturação por idade 
# Slot "harvest" - fishing mortality
# Slot "harvest.spwn" - F mortality before spawning   (0.08 -> ICES WGHANSA, 2014)
# Slot "m.spwn" - M mortality before spawning         (0.08 -> ICES WGHANSA, 2014)

## -- method: read .txt (VPA format) -- ##
##########################################
hom_south <- readFLStock("homdata2015_txt/index_hom.txt")   ## input data from index file (VPA format)
stock.n(hom_south) <- readVPAFile("homdata2015_txt/n_hom.txt")    ## Stock numbers from model outputs
harvest(hom_south) <- readVPAFile("homdata2015_txt/f_hom.txt")    ## F´s from model outputs

## -- check data -- ##
######################
## -- check landings and make consistent
landings.n(hom_south)
landings.wt(hom_south)
apply(landings.n(hom_south) * landings.wt(hom_south), 2, sum)
landings(hom_south) # from .txt file
## hands-on total landings
landings(hom_south) <- apply(landings.n(hom_south) * landings.wt(hom_south), 2, sum)

## -- check discards and make consistent 
discards.wt(hom_south)
discards.n(hom_south)
# set discards to 0 -> then all catches in landings
discards.n(hom_south) <- 0
discards.wt(hom_south) <- landings.wt(hom_south)
discards(hom_south) <- 0
catch(hom_south) <- landings(hom_south)
catch.wt(hom_south) <- landings.wt(hom_south)
catch.n(hom_south) <- landings.n(hom_south)

## -- mean weight at age in the catch = mean weight at age in the stock (WGHANSA, 2014)
stock.wt(hom_south) <- catch.wt(hom_south)

## -- Set plusgroup age
hom_south <- setPlusGroup(hom_south, plusgroup=11)

## -- Set fbar range
range(hom_south)
range(hom_south)[c("minfbar","maxfbar")] <- c(2,10)

## -- set units -- ##
#####################
units(catch(hom_south)) <- "t"
units(catch.n (hom_south)) <- "10^3"
units(catch.wt(hom_south)) <- "kg"
units(discards(hom_south)) <- "t"
units(discards.n(hom_south)) <- "10^3"
units(discards.wt(hom_south)) <- "kg"
units(landings(hom_south)) <- "t"
units(landings.n(hom_south)) <- "10^3f"
units(landings.wt(hom_south)) <- "kg"
units(stock(hom_south)) <- "t"
units(stock.n(hom_south)) <- "10^6"
units(stock.wt(hom_south)) <- "kg"
units(m(hom_south)) <- "m"
units(mat(hom_south)) <- "prop"
units(harvest(hom_south)) <- "f"
units(harvest.spwn(hom_south)) <- "prop"
units(m.spwn(hom_south)) <- "prop"
summary(hom_south)

### -- Check R, F, SSB vs AMISH -- ###
######################################
hom_ICES<-read.csv("stock summary2015.csv")
head(hom_ICES)

## -- test R -- ##
##################
rec(hom_south)
rec.FL <- as.data.frame(rec(hom_south))$data 
rec.ICES <- hom_ICES$recruit
rec.FL-rec.ICES 

## -- test F -- ##
##################
fbar(hom_south)
# getMethod("fbar", "FLStock")
fbar.FL <- as.data.frame(fbar(hom_south))$data
fbar.ICES <- hom_ICES$F2.10
fbar.FL - fbar.ICES 
# f2-10 hands-on
fbar.FL2 <- apply(harvest(hom_south)[3:11,], 2, mean)
# test landings
landings.FL <- apply(landings.n(hom_south) * landings.wt(hom_south), 2, sum)
landings.ICES <- hom_ICES$Landings

## -- test SSB -- ##
####################
#getMethod("ssb", "FLStock")
SSB.FL1<-ssb(hom_south)
# SSB á mão
SSB.FL2<-as.data.frame(colSums(stock.n(hom_south)*exp(-(harvest(hom_south)*harvest.spwn(hom_south) 
                      + m(hom_south)*m.spwn(hom_south))) * stock.wt(hom_south) * mat(hom_south)))$unique.all.unique.1
# SSB á mão sem prop.f e prop.m before spawning
SSB.FL3<-colSums(stock.n (hom_south) * stock.wt(hom_south) * mat(hom_south))
SSB.ICES <- hom_ICES$SSB 

## -- check ICES vs FLStock SSB, R, F -- ##
data.check<-as.data.frame(cbind(year=hom_ICES$year, SSB.FL1, SSB.FL2, SSB.FL3, SSB.ICES, 
                                rec.FL, rec.ICES,landings.FL, landings.ICES, fbar.FL, fbar.FL2,fbar.ICES))
rm(SSB.FL1, SSB.FL2, SSB.FL3, SSB.ICES, fbar.FL, fbar.ICES, rec.FL, rec.ICES,landings.FL,landings.ICES,fbar.FL2)

## -- SSB/R Plot checks  -- ##
############################

## -- Plot the stock-recruitment data ICES vs FLCORE
plot(data.check$SSB.ICES - data.check$SSB.FL1, type="b")
abline(h=0)

plot(ssb(hom_south), rec(hom_south), pch=19, xlab="SSB", ylab="recruits", 
     xlim=c(0, max(ssb(hom_south))), ylim=c(0, max(rec(hom_south))))
points(hom_ICES$SSB, hom_ICES$recruit,pch=1)
lines(lowess(ssb(hom_south), rec(hom_south)), col="blue", lty=2, lwd=2)
lines(lowess(hom_ICES$SSB, hom_ICES$recruit), col="red", lty=2, lwd=2)
abline(lm(data.check$rec.FL~data.check$SSB.FL2), col="blue")
abline(lm(hom_ICES$recruit~hom_ICES$SSB), col="red")
legend(400,13000, c("FLCORE","ICES_AMISH"), lty=c(1,1),
       ,col=c("blue","red"), pch=c(19,1), bty ="n", cex=0.8)

#################################################################
#### ---- EQSIM simulations for southern Horse mackerel ---- ####
#################################################################
library(devtools)
install_github("FLCore", "flr")
install_github("msy", "einarhjorleifsson", ref = "master")

## -- I)Vectors for natural mortality, weights-at-age, maturities, selectivity are 
#        re-sampled at random from user specified range of years from the assessment.Fixing
#        these parameters to an average over specified years can also be set by the user.  
## -- II)Recruitments are re-sampled from their predictive distribution.Uncertainty in the 
#         stock-recruitment model is taken into account by applying model averaging using 
#         smooth AIC weights (Buckland et al. 1997). 
## -- III)In addition assessment errors can be emulated by applying a user-specified error 
#          (CV and autocorrelation) to the intended target fishing mortality.

## -- Set BRP´s
Bpa = 344.70
Blim = Bpa/1.4

## -- S-R expressions for EQSR_FIT
# ricker <- function(ab, ssb) {log(ab$a) + log(ssb) - ab$b * ssb} # eqs_fit original
# segreg <- function(ab, ssb) {log(ifelse(ssb >= ab$b, ab$a, ab$a / ab$b * ssb)) eqs_fit original
# bevholt <- function(ab, ssb) { log(ab$a * ssb / (1 + ab$b * ssb)) # eqs_fit original
eqsr_plot(FIT_hom)

# FIT_hom$sr.det
#-------output-----------
             a            b        cv   model   n  prop
1 4.160224e+01 3.888888e-03 0.5053809  Ricker 593 0.593
2 1.389052e+01 2.677294e+02 0.5063304  Segreg 274 0.274
3 4.225556e+09 1.136238e+06 0.5063303 Bevholt 133 0.133
#------------------

# plot S-R models
eqsr_plot(FIT_hom)


## -- set Hockey-stick from R segmented package 
segreg_user  <- function(ab, ssb) log(ifelse(ssb >= 306.500 , ab$a * 306.500 , ab$a * ssb))

FIT_hom <- eqsr_fit(hom_south, nsamp = 1000)





FIT_hom_segreg<-eqsr_fit(hom_south,nsamp=1000,models = "segreg_user")
FIT_hom_ricker.segreg <- eqsr_fit(hom_south, nsamp = 1000, models = c("Ricker","segreg_user"))
FIT_hom_ricker <- eqsr_fit(hom_south, nsamp = 1000, models = c("Ricker"))

## -- Scenario 1 -> Weighted ricker/segmented (without Btrigger) -- ##
SIM_hom_ricker.segreg<-eqsim_run (FIT_hom_ricker.segreg,
                                  bio.years = c(2004, 2013), #years to generate noise in mat,M and wi
                                  bio.const = FALSE,  #average maturity used (TRUE)
                                  sel.years = c(2008, 2013), # noise in selection at age
                                  sel.const = FALSE, #average selection used (TRUE)
                                  Fscan = seq(0,  0.5, len = 20), #range of Fvalues tested
                                  Fcv = 0.1306593, # F assesment error
                                  Fphi = -0.04325265, # autocorrelation in F assesment error
                                  SSBcv =120.79, 	#Spawning stock biomass error in the advisory year
                                  #ssb_sd2013 in RSSB_weights.csv check this later!
                                  rhologRec=FALSE, 	#A flag for recruitment autocorrelation. If FALSE (default) then not applied
                                  Blim=218.5, Bpa=306.5,
                                  recruitment.trim = c(3,  -3), # two log-value clipping the extreme recruitment values from a continuous lognormal distribution
                                  #Btrigger = 0, # F constant or not
                                  Nrun = 200, #number years to simulate
                                  process.error = TRUE, #stochastic recruitment (TRUE) or mean recruitment
                                  verbose = TRUE, #progress simulation bar
                                  extreme.trim=c(0.05,0.95))

eqsim_plot(SIM_hom_ricker.segreg,catch = TRUE)
eqsim_plot(SIM_hom_ricker.segreg,ymax.multiplier = 0.004,catch = TRUE) ## plot bottom right (thousand tonnes? check)
t(SIM_hom_ricker.segreg$Refs2)

eqsim_plot_range(SIM_hom_ricker)
t(SIM_hom_ricker$refs_interval)

## -- Scenario 2 -> Ricker (without Btrigger) -- ##
SIM_hom_ricker<-eqsim_run (FIT_hom_ricker,
                           bio.years = c(2004, 2013), #years to generate noise in mat,M and wi
                           bio.const = FALSE,  #average maturity used (TRUE)
                           sel.years = c(2008, 2013), # noise in selection at age
                           sel.const = FALSE, #average selection used (TRUE)
                           Fscan = seq(0,  0.5, len = 20), #range of Fvalues tested
                           Fcv = 0.1306593, # F assesment error
                           Fphi = -0.04325265, # autocorrelation in F assesment error
                           SSBcv =120.79, 	#Spawning stock biomass error in the advisory year
                           #ssb_sd2013 in RSSB_weights.csv check this later!
                           rhologRec=FALSE, 	#A flag for recruitment autocorrelation. If FALSE (default) then not applied
                           Blim=218.5, Bpa=306.5,
                           recruitment.trim = c(3,  -3), # two log-value clipping the extreme recruitment values from a continuous lognormal distribution
                           #Btrigger = 0, # F constant or not
                           Nrun = 200, #number years to simulate
                           process.error = TRUE, #stochastic recruitment (TRUE) or mean recruitment
                           verbose = TRUE, #progress simulation bar
                           extreme.trim=c(0.05,0.95))
eqsim_plot(SIM_hom_ricker,catch = TRUE)
eqsim_plot(SIM_hom_ricker,ymax.multiplier = 0.004,catch = TRUE) ###to plot bottom right
t(SIM_hom_ricker$Refs2)

## -- Scenario 3 -> Segmented (without Btrigger) -- ## 
SIM_hom_segreg<-eqsim_run (FIT_hom_segreg,
                           bio.years = c(2004, 2013), #years to generate noise in mat,M and wi
                           bio.const = FALSE,  #average maturity used (TRUE)
                           sel.years = c(2008, 2013), # noise in selection at age
                           sel.const = FALSE, #average selection used (TRUE)
                           Fscan = seq(0,  0.5, len = 20), #range of Fvalues tested
                           Fcv = 0.1306593, # F assesment error
                           Fphi = -0.04325265, # autocorrelation in F assesment error
                           SSBcv =120.79, 	#Spawning stock biomass error in the advisory year
                           #ssb_sd2013 in RSSB_weights.csv check this later!
                           rhologRec=FALSE, 	#A flag for recruitment autocorrelation. If FALSE (default) then not applied
                           Blim=218.5, Bpa=306.5,
                           recruitment.trim = c(3,  -3), # two log-value clipping the extreme recruitment values from a continuous lognormal distribution
                           #Btrigger = 0, # F constant or not
                           Nrun = 200, #number years to simulate
                           process.error = TRUE, #stochastic recruitment (TRUE) or mean recruitment
                           verbose = TRUE, #progress simulation bar
                           extreme.trim=c(0.05,0.95))

eqsim_plot(SIM_hom_segreg,catch = TRUE)
eqsim_plot(SIM_hom_segreg,ymax.multiplier = 0.004,catch = TRUE) ###to plot bottom right
t(SIM_hom_segreg$Refs2)

## -- Scenario 1a -> Weighted segmented and ricker(with Btrigger) -- ## 
SIM_hom_1.tri<-eqsim_run (FIT_hom_ricker.segreg,
                          bio.years = c(2004, 2013), #years to generate noise in mat,M and wi
                          bio.const = FALSE,  #average maturity used (TRUE)
                          sel.years = c(2008, 2013), # noise in selection at age
                          sel.const = FALSE, #average selection used (TRUE)
                          Fscan = seq(0,  0.5, len = 20), #range of Fvalues tested
                          Fcv = 0.1306593, # F assesment error
                          Fphi = -0.04325265, # autocorrelation in F assesment error
                          SSBcv =120.79, 	#Spawning stock biomass error in the advisory year
                          #ssb_sd2013 in RSSB_weights.csv check this later!
                          rhologRec=FALSE, 	#A flag for recruitment autocorrelation. If FALSE (default) then not applied
                          Blim=218.5, Bpa=306.5,
                          recruitment.trim = c(3,  -3), # two log-value clipping the extreme recruitment values from a continuous lognormal distribution
                          Btrigger = 306.5, # F constant or not
                          Nrun = 200, #number years to simulate
                          process.error = TRUE, #stochastic recruitment (TRUE) or mean recruitment
                          verbose = TRUE, #progress simulation bar
                          extreme.trim=c(0.05,0.95))
eqsim_plot(SIM_hom_1.tri,catch = TRUE)
eqsim_plot(SIM_hom_1.tri,ymax.multiplier = 0.007,catch = TRUE) ###to plot bottom right
t(SIM_hom_1.tri$Refs2)

## -- Scenario 2a -> ricker(with Btrigger) -- ## 
SIM_hom_2.tri<-eqsim_run (FIT_hom_ricker,
                          bio.years = c(2004, 2013), #years to generate noise in mat,M and wi
                          bio.const = FALSE,  #average maturity used (TRUE)
                          sel.years = c(2008, 2013), # noise in selection at age
                          sel.const = FALSE, #average selection used (TRUE)
                          Fscan = seq(0,  0.5, len = 20), #range of Fvalues tested
                          Fcv = 0.1306593, # F assesment error
                          Fphi = -0.04325265, # autocorrelation in F assesment error
                          SSBcv =120.79, 	#Spawning stock biomass error in the advisory year
                          #ssb_sd2013 in RSSB_weights.csv check this later!
                          rhologRec=FALSE, 	#A flag for recruitment autocorrelation. If FALSE (default) then not applied
                          Blim=218.5, Bpa=306.5,
                          recruitment.trim = c(3,  -3), # two log-value clipping the extreme recruitment values from a continuous lognormal distribution
                          Btrigger = 306.5, # F constant or not
                          Nrun = 200, #number years to simulate
                          process.error = TRUE, #stochastic recruitment (TRUE) or mean recruitment
                          verbose = TRUE, #progress simulation bar
                          extreme.trim=c(0.05,0.95))
eqsim_plot(SIM_hom_2.tri,catch = TRUE)
eqsim_plot(SIM_hom_2.tri,ymax.multiplier = 0.007,catch = TRUE) ###to plot bottom right
t(SIM_hom_2.tri$Refs2)

## -- Scenario 3a -> segmented (with Btrigger) -- ## 
SIM_hom_3.tri<-eqsim_run (FIT_hom_segreg,
                          bio.years = c(2004, 2013), #years to generate noise in mat,M and wi
                          bio.const = FALSE,  #average maturity used (TRUE)
                          sel.years = c(2008, 2013), # noise in selection at age
                          sel.const = FALSE, #average selection used (TRUE)
                          Fscan = seq(0,  0.5, len = 20), #range of Fvalues tested
                          Fcv = 0.1306593, # F assesment error
                          Fphi = -0.04325265, # autocorrelation in F assesment error
                          SSBcv =120.79, 	#Spawning stock biomass error in the advisory year
                          #ssb_sd2013 in RSSB_weights.csv check this later!
                          rhologRec=FALSE, 	#A flag for recruitment autocorrelation. If FALSE (default) then not applied
                          Blim=218.5, Bpa=306.5,
                          recruitment.trim = c(3,  -3), # two log-value clipping the extreme recruitment values from a continuous lognormal distribution
                          Btrigger = 306.5, # F constant or not
                          Nrun = 200, #number years to simulate
                          process.error = TRUE, #stochastic recruitment (TRUE) or mean recruitment
                          verbose = TRUE, #progress simulation bar
                          extreme.trim=c(0.05,0.95))

eqsim_plot(SIM_hom_3.tri,catch = TRUE)
eqsim_plot(SIM_hom_3.tri,ymax.multiplier = 0.004,catch = TRUE) ###to plot bottom right
t(SIM_hom_3.tri$Refs2)


## -- F error -- ##
frat<-c(0.450201,0.607989,0.492477,0.291888)
sd(frat)
fphi<-acf(frat)$acf[2]
#fphi<-mean(acf(frat)$acf[2],acf(frat)$acf[3],acf(frat)$acf[4])
fcv<-sd(frat)*sqrt(1-fphi^2)
fphi
#[1] -0.04325265
fcv
#[1] 0.1306593
