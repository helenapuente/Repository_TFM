# 1) In this script we convert the southern horse mackerel assesment output 
# from the AMISH model into: i) FLStock object ii) S-R data with 95% CI
# 2) The Ricker, Beverton-holt and Hockey stick models are tested to data
# 3) the Eqsim routines (S-R fit and simulations) are tested and compared 
# 4) User-defined: fbar range (~line 109)
#-----------------------------------------------------
# 0. Getting started - data and libraries
#-----------------------------------------------------
rm(list=ls())

# Load libraries
library(PBSmodelling)
library(devtools)
install_github("flr/FLCore")
install_github("flr/ggplotFL")
#install_github("flr/FLBRP")#say no
install.packages(c( 'FLa4a', 'FLash',  'FLBRP', 'FLEDA'),repos='http://flr-project.org/R')
#install.packages(c('FLCore', 'FLa4a', 'FLash', 'ggplotFL', 'FLBRP', 'FLEDA'),repos='http://flr-project.org/R')
install_github("flr/FLBRP")
install_github("wgmg/msy")
#install_github("flr/FLash")#say no
library(segmented)
library(ggplot2)
library(FLCore)
library(msy)
library(FLash)
library(FLBRP)

# Read assessment files
imod <- readList("data/hm2015_nozero.dat") 
mod <- readList("data/For_R.dat") 

#-----------------------------------------------------
# 1. FLStock object and S-R data for analysis 
#-----------------------------------------------------
# Why do we need an FLStock object?
# By holding stock data in a common format we can compute functions and methods, 
# implemented in this library, e.g. ssb() rec(). 
# Additionally the input of EqSim routines uses FLStock objects 

# set numbers of assessment years
year <- c(imod$"Start year":imod$"End year")

# set age groups 
age <- c(imod$"Youngest age":imod$"Oldest age")

# catch-at-age
catch.n <- as.FLQuant(t(imod[[12]])[,1:length(year)],
                      dimnames=list(age = age, year= year))

# catch weight-at-age; set units kg
catch.wt <- as.FLQuant(t(imod[[13]]/1000), dimnames=list(age = age, year= year))

# numbers-at-age
stock.n <- as.FLQuant(t(mod$N[,-1]*1000), dimnames=list(age = age, year= year))

# natural mortality
m <- as.FLQuant(data.frame(expand.grid(age = age, year = year), data=mod$natmort), 
                dimnames=list(age = age, year= year))

# maturity-at-age; set maturity to females & males 
mat <- as.FLQuant(data.frame(expand.grid(age = age, year = year), data=imod$"Maturity at Age"), 
                  dimnames=list(age = age, year= year))
##GC selectivity fishery******************

sel.pattern <- as.FLQuant(t(mod$sel_ind_1[,-c(1,2)]), dimnames=list(age = age, year= year))

# F-at-age
harvest <- as.FLQuant(t(mod$TotF), dimnames=list(age = age, year= year))

# F mortality before spawning
harvest.spwn <- as.FLQuant(data.frame(expand.grid(age = age, year = year), 
                  data=(imod$"Month of Spawning"-1)/12), dimnames=list(age = age, year= year))

# M mortality before spawning 
m.spwn <- harvest.spwn


## -- Create an FLStock for this species with 
# i) mean weight at age in the stock = mean-weight at age in the catch
# ii) negligible discards = 0 -> catches = landings
hom <- FLStock(name = "Horse Mackerel IXa(South)",desc="created from AMISH .dat files", catch.n = catch.n,
                    catch.wt = catch.wt, stock.n = stock.n, stock.wt = catch.wt, m = m, mat = mat,     
                    harvest = harvest, harvest.spwn = harvest.spwn, m.spwn = m.spwn) 

# set units
units(catch.n (hom)) <- "10^3"
units(catch.wt(hom)) <- "kg"
units(stock.n(hom)) <- "10^3"
units(stock.wt(hom)) <- "kg"
units(m(hom)) <- "m"
units(mat(hom)) <- "prop"
units(harvest(hom)) <- "f"
units(harvest.spwn(hom)) <- "prop"
units(m.spwn(hom)) <- "prop"

# set discards to 0 -> then all landings as catches 
discards.wt(hom) <- catch.wt(hom)
discards.n(hom) <- 0
discards(hom) <- 0
units(discards(hom)) <- "t" 
units(discards.n(hom)) <- "10^3" 
units(discards.wt(hom)) <- "kg" 
landings.wt(hom) <- catch.wt(hom) 
landings.n(hom) <- catch.n(hom) 

units(catch (hom)) <- "t"
units(landings (hom)) <- "t"
 # total catches (in tonnes)
catch <- as.FLQuant(t(imod[[7]]), dimnames=list(year= year))
catch(hom) <- apply(catch.n(hom) * catch.wt(hom), 2, sum)
landings(hom) <- catch(hom) 
# So make consistent - use the computeLandings() method
#landings(hom)=computeLandings(hom)
#units(landings(hom))<-"t"

#! sop check
sop <- catch/catch(hom)
plot(sop)

# total stock (in tonnes)
stock(hom) <- apply(stock.n(hom) * stock.wt(hom), 2, sum) 
units(stock(hom)) <- "t"

## -- final settings
# Set plusgroup age
hom <- setPlusGroup(hom, plusgroup = max(age))

# Set fbar range ---- User defined
range(hom)[c("minfbar","maxfbar")] <- c(2,10)

# cleanup
rm(catch.n, catch.wt, catch, sop, stock.n, m, mat, harvest, harvest.spwn, m.spwn)

# If you want to inspect FLCORE methods you can try:
# FLSR -> Stock-recruitment relationships
# FLBRP	-> Biological Reference Points
# FLAdvice	-> Reference Points and Advice
# FLAssess	-> Generic classes and methods for stock assessment models
# FLBEIA -> Bio-Economic Impact Assessment of Management strategies using FLR

#--------------------------------
# 1.1. S-R data for analysis 
#--------------------------------

# recruits 
r <- mod$R[,2]
# SSB 
ssb <- ssb(hom)

# SSB from AMISH output (females & males; 000?t)
# Uses a single value of stock(wt) for the entire series! This estimate is only 
# used to compute the CV and estimate the standard deviation of the corrected ssb
amish_ssb <- subset(mod$SSB[,2], mod$SSB[,1] >= min(year) & mod$SSB[,1] <= max(year))*2 / 1000

# standard deviation
r.sd <- mod$R[,3]
amish_ssb.sd <- subset(mod$SSB[,3], mod$SSB[,1] >= min(year) & mod$SSB[,1] <= max(year)) / 1000 *2

# CV from model
amish_ssb.cv <- amish_ssb.sd / amish_ssb
#apply CV to estimate the standard deviation of corrected ssb
ssb.sd <- ssb * amish_ssb.cv 

  
# create weight vectors -> (1/var) / sum (1/var) inverse variance scaled to 1 
r.w <- (1/r.sd^2) / sum((1/r.sd^2))
ssb.w <- (1/ssb.sd^2) / sum((1/ssb.sd^2))

# create R+SSB weight vector - > SQRT (1/var r + 1/var ssb) / sum (SQRT (1/var.r + 1/var.ssb))
rssb.w <- (1 / sqrt(r.w^2 + ssb.sd^2)) / sum ((1 / sqrt(r.w^2 + ssb.sd^2)))

## -- data matrix for S-R analysis
rssb <- as.data.frame(cbind(year, r, ssb, r.sd, ssb.sd, r.w, ssb.w,rssb.w))
names(rssb)<-c("year", "r", "ssb", "r.sd", "ssb.sd", "r.w", "ssb.w","rssb.w")
write.csv(rssb, "rssb.csv")
plot(rssb[ ,1],rssb[ ,6], main="R weight")
plot(rssb[ ,1],rssb[ ,8], main="R -SSB weight")
plot(rssb[ ,1],rssb[ ,7], main="SSB weight")

#cleanup
rm(ssb, r, ssb.sd, r.sd, ssb.w, r.w,rssb.w,amish_ssb.sd,amish_ssb,amish_ssb.cv)

#-----------------------------------------------------
# 2.1. S-R relationships with weights (SSB error)
#-----------------------------------------------------
## -- RICKER -> aSSB * exp(-bSSB) 
# starting values from Ricker linear formulation -> log(R/SSB) = log(a) - b*SSB 
lmR <- lm(log(r/ssb) ~ ssb, data=rssb)
svR <- list(a = exp(lmR$coef[1]), b = -lmR$coef[2])

# fit and parameters
srRicker <- nls(r ~ a * ssb * exp(-b * ssb), data=rssb, start=svR, weights = ssb.w)
srRicker.a <- coef(srRicker)[1]
srRicker.b <- coef(srRicker)[2]

plot(rssb$r,rssb$ssb, ylim=c(0,500000),xlim=c(0,13000) )
s <- seq(from = 0, to = 13000, length = 23)
m <- nls(r ~ a * ssb * exp(-b * ssb), data=rssb, start=svR, trace = T)
lines(s, predict(m, list(x = s)), col = "green")
lines(s, predict(srRicker, list(x = s)), col = "green")


## -- HOCKEY-STICK -> ssb < b, a * ssb & ssb >= b, a * b 
# fit a regression line through the origin
srlm <- lm(r ~ 0 + ssb, data=rssb, weights = ssb.w)

# find breakpoint
srseg <- segmented(srlm, seg.Z = ~ssb, psi = mean(rssb$ssb), w = ssb.w)
##**plot.segmented(srseg)  / lines.segmented(srseg) / points.segmented(srseg) ver plot

# Hockey stick parameters
srHockey.a <- srlm$coef
srHockey.b <- srseg$psi[2] 

## -- Beverton-Holt -> a * SSB/(1 + b * SSB)
# starting values from Beverton-Holt linear formulation -> 1/R = b/a + 1/a * 1/SSB
lmBH <- lm(1/r ~ 1/ssb, data=rssb)
# intercept = b/a; slope=1/a -> a = 1/slope: b = intercept/slope
svBH <- list(a = 1/(lmBH$coef[1]), b = lmBH$coef[2]/lmBH$coef[1])
srBevholt <- nls(r ~ a * ssb / (1 + b * ssb), data=rssb, start=svBH, weights = ssb.w)
# - no fit to B-H! 

# -- BH from user-defined stepness 
# The reparameterised B-H in terms of steepness leads to:
# define steepness = 0.8
steep <- 0.8
# compute SSB per recruit at zero fishing mortality (stock numbers with F=0 -> then apply M and mat)
spr0 <- as.numeric(ssbpurec(hom))
# proxy carrying capacity
srBevholt.a <- max(rssb$r)
# b = a*spr0*(1.0 /steepness  1.0)/4.00.

srBevholt.b <- srBevholt.a * spr0 * (1.0 / steep - 1.0) / 4.0 

#-----------------------------------------------------
# 2.2. S-R relationships with combined weights from R+SSB (ESTO REPETIDO ANTERIOR TAMBIEN CON WEIGHT)
#-----------------------------------------------------
## -- Ricker combined 
comb.srRicker <- nls(r ~ a * ssb * exp(-b * ssb), data=rssb, start=svR, weights = rssb.w)
comb.srRicker.a <- coef(comb.srRicker)[1]
comb.srRicker.b <- coef(comb.srRicker)[2]

## -- Hockey-stick combined 
comb.srlm <- lm(r ~ 0 + ssb, data=rssb, weights = rssb.w)
# find breakpoint
comb.srseg <- segmented(comb.srlm, seg.Z = ~ssb, psi = mean(rssb$ssb), w = rssb.w)
# Hockey stick parameters
comb.srHockey.a <- comb.srlm$coef
comb.srHockey.b <- comb.srseg$psi[2] 
##**plot.segmented(comb.srseg)  / lines.segmented(comb.srseg) / points.segmented(comb.srseg) ver plot
## -- Beverton-Holt combined 
comb.srBevholt <- nls(r ~ a * ssb / (1 + b * ssb), data=rssb, start=svBH, weights = rssb.w)
# - no fit to B-H! 
# from steepness formulation
comb.srBevholt.a <- srBevholt.a
comb.srBevholt.b <- srBevholt.b

#-----------------------------------------------------
# 3. EQSIM - Equilibrium stochastic software 
#-----------------------------------------------------
# EqSim is a stochastic equilibrium software with a collection of methods to estimate 
# equilibrium reference points for fish stocks

#--------------------------------
# 3.1. EQSR -> S-R FIts 
#--------------------------------
# EQSR FIT formulations:
# ricker <- log(a) + log(ssb) - b * ssb
# segreg <- log(ifelse(ssb >= b, a * b, a * ssb))
# bevholt <- log(a * ssb / (1 + b * ssb))

## If you want to use ssb computed from other sources use:
# ssb_user < - rssb$ssb # e.g. output AMISH
## load changes to eqsr_fit function
# source("R/eqsr_fit_hom.r")

# Uncertainty in the stock-recruitment models is taken into account by applying model 
# averaging using smooth AIC weights (Buckland et al. 1997).
eqsr_Buckland <- eqsr_fit(hom, nsamp = 1000) 
# EqSR fit Ricker
eqsr_Ricker<-eqsr_fit(hom, 100, models = c("Ricker")) 
# EqSR fit Hockey-stick
eqsr_Hockey<-eqsr_fit(hom, 1000, models = c("Segreg")) 
# EqSR fit Beverton
eqsr_Bevholt<-eqsr_fit(hom, 1000, models = c("Bevholt"))

#make plots
eqsr_plot(eqsr_Buckland,n=1000)#  eqsr_plot(eqsr_Ricker)
eqsr_plot(eqsr_Buckland, 1000, ggPlot=T)#   eqsr_plot(eqsr_Ricker, 1000, ggPlot=T)

#get parameters
eqall <- eqsr_Buckland$sr.det;  eqsr_Ricker$sr.det##value deterministic
eqRicker.a <- median(eqsr_Ricker$sr.sto$a)#stochastic distribution of the estimated model and parameters
eqRicker.b <- median(eqsr_Ricker$sr.sto$b)
eqHockey.a <- median(eqsr_Hockey$sr.sto$a)
eqHockey.b <- median(eqsr_Hockey$sr.sto$b)
eqBevholt.a <- median(eqsr_Bevholt$sr.sto$a)
eqBevholt.b <- median(eqsr_Bevholt$sr.sto$b)

# user option to remove extreme observations -> e.g. 1996, 2011, 2012
# hom_buckland_out <- eqsr_fit_hom(hom, 1000, remove.years = c(1996,2011,2012))

#--------------------------------
# 3.2. S-R FIts comparisons
#--------------------------------
# make table with all parameters 
sr.all <- round(matrix(c(srRicker.a, srRicker.b, comb.srRicker.a, comb.srRicker.b, 
                        eqRicker.a, eqRicker.b, eqall$a[1], eqall$b[1],srHockey.a,
                        srHockey.b, comb.srHockey.a, comb.srHockey.b, eqHockey.a,
                        eqHockey.b, eqall$a[2], eqall$b[2], srBevholt.a,srBevholt.b,
                        comb.srBevholt.a, comb.srBevholt.b, eqBevholt.a, eqBevholt.b, 
                        eqall$a[3], eqall$b[3]), nrow=8, ncol=3), 3)
colnames(sr.all) <- c("Ricker", "Hockey-Stick", "Beverton-Holt")
rownames(sr.all) <- c("weight a", "weight b", "comb.weight a","comb.weight b", "stochastic a", "stochastic b",
                       "deterministic a", "deterministic b")
write.csv(sr.all,"outputs/SRmodels.parameters.csv")

# clean up
#rm(srHockey.a, srHockey.b, srRicker.a, srRicker.b, eqRicker.a, eqRicker.b, eqHockey.a, eqHockey.b, eqBevholt.a,eqBevholt.b)

#--------------------------------
# 3.3. EQSIM -> Stochastic simulations
#--------------------------------
# Evaluation of suitable BRP (MSY) should include stochasticity in biological parameters
# period should be chosen that reflects the current regime and variability
# Selection pattern variability should also be included in the evaluation
# period should be chosen that reflects the current fishing and variability 
# MSY evaluations require not just stochasticity but also assessment/advice error

# Set BRP?s
Blim = 
Btrigger=
Bpa =

## -- Scenario 2 (Ricker S-R; default settings)
# The simulated populations are projected forward 200yr for a range of F's values
# (total sims = 200 * rangeF) and the last 50yr are retained to compute the BRPs
  hom_scenario1 <- eqsim_run (eqsr_Buckland,bio.years = c(2004,2014), # years to generate noise in mat,M and wi
                              bio.const = FALSE,  # average maturity used (if TRUE)
                              sel.years = c(2004,2014), # noise in selection at age
                              sel.const = FALSE, # average selection used (if TRUE)
                              Fscan = seq(0, 0.5, len = 51), # range of Fvalues tested
                              # Fcv = 0.25, # F assesment error -> default error WGMSYREF 2015
                              #Fphi = 0.30, # autocorrelation in F error -> default acf WGMSYREF 2015
                              #SSBcv = 81.9639, # Spawning stock biomass error in the advisory year
                              rhologRec=FALSE, # A flag for recruitment autocorrelation. If FALSE (default) then not applied
                              # Blim=100, 
                              # Bpa= ,
                              # Btrigger = 0, # applying a standard ICES HCR (if TRUE)
                              Nrun = 100, # number years to simulate
                              process.error = TRUE, # stochastic recruitment (TRUE) or mean recruitment
                              verbose = TRUE, # progress simulation bar
                              recruitment.trim = c(3,-3), # two log-value clipping the extreme recruitment values
                              extreme.trim=c(0.05,0.95)) # another option to trim the extreme recruitment values
names(hom_scenario1)
#[1] "ibya"          "rbya"          "rby"           "rbp"           "Blim"          "Bpa"           "Refs"         
#[8] "pProfile"      "id.sim"        "refs_interval" "Refs2"        

  hom_scenario2 <- eqsim_run (eqsr_Ricker,bio.years = c(2004,2014), # years to generate noise in mat,M and wi
                              bio.const = FALSE,  # average maturity used (if TRUE)
                              sel.years = c(2004,2014), # noise in selection at age
                              sel.const = FALSE, # average selection used (if TRUE)
                              Fscan = seq(0, 0.5, len = 20), # range of Fvalues tested
                              # Fcv = 0.25, # F assesment error -> default error WGMSYREF 2015
                              #Fphi = 0.30, # autocorrelation in F error -> default acf WGMSYREF 2015
                              #SSBcv = 81.9639, # Spawning stock biomass error in the advisory year
                              rhologRec=FALSE, # A flag for recruitment autocorrelation. If FALSE (default) then not applied
                              # Blim=100, 
                              # Bpa= ,
                              # Btrigger = 0, # applying a standard ICES HCR (if TRUE)
                              Nrun = 100, # number years to simulate
                              process.error = TRUE, # stochastic recruitment (TRUE) or mean recruitment
                              verbose = TRUE, # progress simulation bar
                              recruitment.trim = c(3,-3), # two log-value clipping the extreme recruitment values
                              extreme.trim=c(0.05,0.95)) # another option to trim the extreme recruitment values)
## -- Scenario 2 (Hockey-Stick S-R model; user defined settings)
# i)Vectors for natural mortality, weights-at-age, maturities, selectivity are 
#    re-sampled at random from user specified range of years from the assessment.Fixing
#    these parameters to an average over specified years can also be set by the user.  
#  ii)Recruitments are re-sampled from their predictive distribution with the option
#     to remove the extreme observations. 
#   iii)In addition assessment errors (CV and autocorrelation) can be emulated by applying 
#       a user-specified error to the intended target fishing mortality.
#    iv)User can define Blim, Bpa and/or Btrigger (to test HCR)


hom_scenario3 <- eqsim_run (eqsr_Hockey,
                            bio.years = c(2004,2014), # years to generate noise in mat,M and wi
                            bio.const = FALSE,  # average maturity used (if TRUE)
                            sel.years = c(2004,2014), # noise in selection at age
                            sel.const = FALSE, # average selection used (if TRUE)
                            Fscan = seq(0, 0.5, len = 20), # range of Fvalues tested
                            Fcv = 0.25, # F assesment error of F in the advisory year -> default error WGMSYREF 2015
                            Fphi = 0.30, # autocorrelation of F in assessment error -> default acf WGMSYREF 2015
                            #SSBcv = 81.9639, # The assessment error in Spawning stock biomass  in the advisory year
                            rhologRec=FALSE, # A flag for autocorrelation in recruitment residuals.If FALSE (default) then not applied
                            #Blim=100, 
                            # Bpa= ,
                            # Btrigger = 0, # applying a standard ICES HCR (if TRUE) is the location of a modifier of a HCR upon which F_advisory becomes linearily reduced. If Btrigger is 0 (default) this is equivalent to a constant F-rule.
                            Nrun = 100, # number years to simulate forward 
                            process.error = TRUE, # stochastic recruitment (TRUE) or mean recruitment
                            verbose = TRUE, # progress simulation bar
                            recruitment.trim = c(3,-3), # two log-value clipping the extreme recruitment values
                            extreme.trim=c(0.05,0.95)) # another option to trim the extreme recruitment values

## plots and outputs (examples)
# Median Fmsy
eqsim_plot_range(hom_scenario1,type="median")
# Mean Fmsy
eqsim_plot_range(hom_scenario1,type="mean")
# Median SSBmsy
eqsim_plot_range(hom_scenario1, type="ssb")
# all plots
eqsim_plot(hom_scenario1,catch = TRUE)
pdf("figs/11.Scenario2.plot.pdf")
eqsim_plot_range(hom_scenario1, type="carmen")
dev.off()

 #Resuts 
 
    #ibya (input by year and age) contains the biological and fisheries input data.
    #rby (results by year) contains the stock summary data.
    #rbp (results by probability) contains the 0.025, 0.05, 0.25, 0.5, 0.75, 0.95, 0.975 percentiles of the simulations of SSB, catch, landings and recruitment for each Fscan value.
    #Blim B_lim input value
    #Bpa B_pa input value
    #Refs Calculated reference points
    #pProfile The probability profiles for a given target F for B_lim, B_pa and F_msy (both for catch and landings).
    #refs_interval The F_msy interval and 5% percentile risk of going below B_lim (per WKFMSYREF3)

# Reference points
t(hom_scenario2$refs_interval)
t(hom_scenario2$Refs)
t(hom_scenario2$Refs2)

write.csv(t(hom_scenario2$Refs), "outputs/Scenario2.results.csv")
write.csv(t(hom_scenario2$refs_interval),"outputs/Scenario2.FMSY.csv")

#####escenarios
hom_scenario1 <- eqsim_run (eqsr_Buckland)
hom_scenario2 <- eqsim_run (eqsr_Ricker)
hom_scenario3 <- eqsim_run (eqsr_Hockey)

hom_scenario1hockey
hom_scenario1ricker
hom_scenario1buck
hom_scenario1hockey2 #------------ Hockey-Stick (forced breakpoint=136) ---------#
## plots and outputs (examples)
# Median Fmsy
eqsim_plot_range(hom_scenario1,type="median")
# Mean Fmsy
eqsim_plot_range(hom_scenario1,type="mean")

# Median SSBmsy
eqsim_plot_range(hom_scenario1, type="ssb")
# all plots
eqsim_plot(hom_scenario1,catch = TRUE)
pdf("figs/11.Scenario2.plot.pdf")
eqsim_plot_range(hom_scenario1, type="carmen")
dev.off()

                            
                            