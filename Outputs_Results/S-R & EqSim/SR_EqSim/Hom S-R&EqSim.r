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
library(segmented)
library(ggplot2)
#install_github("flr/FLCore") # load the latest version
library(FLCore) 
#install_github("wgmg/msy") # load the latest version
library(msy)
setwd("C:/Users/helen/Documents/TFM/S-R & EqSim/SR_EqSim")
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
stock.n <- as.FLQuant(t(mod$N[,-1]), dimnames=list(age = age, year= year))

# natural mortality
m <- as.FLQuant(data.frame(expand.grid(age = age, year = year), data=mod$natmort), 
                dimnames=list(age = age, year= year))

# maturity-at-age; set maturity to females & males 
mat <- as.FLQuant(data.frame(expand.grid(age = age, year = year), data=imod$"Maturity at Age"), 
                  dimnames=list(age = age, year= year))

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
                    harvest = harvest, harvest.spwn = harvest.spwn, m.spwn = m.spwn ) 

# set units
units(catch.n (hom)) <- "10^3"
units(catch.wt(hom)) <- "kg"
units(stock.n(hom)) <- "10^6"
units(stock.wt(hom)) <- "kg"
units(m(hom)) <- "m"
units(mat(hom)) <- "prop"
units(harvest(hom)) <- "f"
units(harvest.spwn(hom)) <- "prop"
units(m.spwn(hom)) <- "prop"

# set discards to 0 -> landings Wt and N as catches 
discards.wt(hom) <- catch.wt(hom)
discards.n(hom) <- 0
discards(hom) <- 0
units(discards.n(hom)) <- "10^3" 
units(discards.wt(hom)) <- "kg" 
landings.wt(hom) <- catch.wt(hom) 
landings.n(hom) <- catch.n(hom) 

# total catches (in tonnes) -> then landings as catches
catch <- as.FLQuant(t(imod[[7]]), dimnames=list(year= year))
catch(hom) <- apply(catch.n(hom) * catch.wt(hom), 2, sum)
landings(hom)<-catch(hom)

#! sop check
sop <- catch/catch(hom)

# total stock (in tonnes)
stock(hom) <- apply(stock.n(hom) * stock.wt(hom), 2, sum) * 1000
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
ssb <- as.vector(ssb(hom))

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

## -- HOCKEY-STICK -> ssb < b, a * ssb & ssb >= b, a * b 
# fit a regression line through the origin
srlm <- lm(r ~ 0 + ssb, data=rssb, weights = ssb.w)

# find breakpoint
srseg <- segmented(srlm, seg.Z = ~ssb, psi = mean(rssb$ssb), w = ssb.w)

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
# b = a*spr0*(1.0 /steepness  1.0)/4.0
srBevholt.b <- srBevholt.a * spr0 * (1.0 / steep - 1.0) / 4.0 

#-----------------------------------------------------
# 2.2. S-R relationships with combined weights from R+SSB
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
# fit only Ricker
eqsr_Ricker<-eqsr_fit(hom, 1000, models = c("Ricker")) 
# fit only Hockey-stick
eqsr_Hockey<-eqsr_fit(hom, 1000, models = c("Segreg")) 
# fit only Beverton
eqsr_Bevholt<-eqsr_fit(hom, 1000, models = c("Bevholt"))

#make plots
eqsr_plot(eqsr_Buckland)
eqsr_plot(eqsr_Buckland, 1000, ggPlot=T)

#get parameters
eqall <- eqsr_Buckland$sr.det
eqRicker.a <- median(eqsr_Ricker$sr.sto$a)
eqRicker.b <- median(eqsr_Ricker$sr.sto$b)
eqHockey.a <- median(eqsr_Hockey$sr.sto$a)
eqHockey.b <- median(eqsr_Hockey$sr.sto$b)
eqBevholt.a <- median(eqsr_Bevholt$sr.sto$a)
eqBevholt.b <- median(eqsr_Bevholt$sr.sto$b)

# user option to remove extreme observations -> e.g. 1996, 2011, 2012
# hom_buckland_out <- eqsr_fit_hom(hom, 1000, remove.years = c(1996,2011,2012))

#-------------------------------------------------------
# 3.2. S-R Fits comparisons EQSIM vs Weighted S-R Models
#-------------------------------------------------------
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
#rm(srHockey.a, srHockey.b, srRicker.a, srRicker.b,srBevholt.a,srBevholt.b, comb.srHockey.a,
#   comb.srHockey.b, comb.srRicker.a, comb.srRicker.b, comb.srBevholt.b,comb.srBevholt.a,
#   eqRicker.a, eqRicker.b, eqHockey.a,eqHockey.b, eqBevholt.a,eqBevholt.b)

#--------------------------------
# 3.3. EQSIM -> Stochastic simulations
#--------------------------------
# Evaluation of suitable BRP (MSY) should include stochasticity in biological parameters
# period should be chosen that reflects the current regime and variability
# Selection pattern variability should also be included in the evaluation
# period should be chosen that reflects the current fishing and regimes
# MSY evaluations require not just stochasticity but also assessment/advice error
#
# The simulated populations are projected forward 200yr for a range of F's values
# (total simulations = Nrun populations * rangeF) and the last 50yr are retained 
# to compute the BRPs

# Set BRP?s (Optional; you can set in eqsim_run arguments)
Blim = 
Btrigger=
Bpa =
# Latest estimated F assesment error - WKMSYREF4, 2015 (Optional; you can set in eqsim_run arguments)
Fcv=0.233  
Fphi=0.423    
  
## ---- SIMULATION EXAMPLE (Hockey-Stick S-R model with Blim and Btrigger) ----- ##
# i)Vectors for natural mortality, weights-at-age, maturities, selectivity are 
#    re-sampled at random from user specified range of years from the assessment.Fixing
#    these parameters to an average over specified years can also be set by the user.  
#  ii)Recruitments are re-sampled from their predictive distribution with the option
#     to remove the extreme observations. 
#   iii)In addition assessment errors (CV and autocorrelation) can be emulated by applying 
#       a user-specified error to the intended target fishing mortality.
#    iv)User can define Blim, Bpa and/or Btrigger (to test HCR)

hom_example.scenario <- eqsim_run (
  eqsr_Hockey,                   # S-R model
  bio.years = c(2004,2014),      # years to generate noise in wi (mat and M fixed from the assessment)
  bio.const = FALSE,             # average maturity used (if TRUE)
  sel.years = c(2004,2014),      # noise in selection at age
  sel.const = FALSE,             # average selection used (if TRUE)
  Fscan = seq(0, 0.5, len = 51), # range of Fvalues tested (try to avoid interpolations by choosing the correct length)
  Fcv = 0.233,                   # F assesment error -> default error WKMSYREF4, 2016
  Fphi = 0.423,                  # autocorrelation in F error -> default acf WKMSYREF4, 2016
  # SSBcv =                      # Spawning stock biomass error in the advisory year
  rhologRec=FALSE,               # A flag for recruitment autocorrelation. If FALSE (default) then not applied
  Blim=100,
  # Bpa= ,
  Btrigger = 136,                # applying a standard ICES HCR (if TRUE)
  Nrun = 200,                    # number populations to simulate
  process.error = TRUE,          # stochastic recruitment (TRUE) or mean recruitment
  verbose = TRUE,                # progress simulation bar
  #recruitment.trim = c(3,-3),   # two log-value clipping the extreme recruitment values
  #extreme.trim=c(0.05,0.95)
  )

# >names(hom_example.scenario)
# "ibya"          "rbya"          "rby"           "rbp"          
# "Blim"          "Bpa"           "Refs"          "pProfile"     
# "id.sim"        "refs_interval" "Refs2"  

# Simulation results summary
t(hom_example.scenario$Refs2) 
t(hom_example.scenario$refs_interval)
t(hom_example.scenario$Refs)

# Get F?s rounded up to 2 decimal places
Fmsy = as.numeric(round(t(hom_example.scenario$Refs2[2,4]), 2)) # set Fmsy
Ftarget = 0.11                                                  # set user defined F=0.11
Fp.5 = as.numeric(round(t(hom_example.scenario$Refs2[1,1]), 2)) # set F p.0.5

# Extract simulation results with F, Biomass and Yield CI
hom_example.scenario$rbp[hom_example.scenario$rbp[,1] == Fmsy ,]   
hom_example.scenario$rbp[hom_example.scenario$rbp[,1] == Ftarget ,] 
hom_example.scenario$rbp[hom_example.scenario$rbp[,1] == Fp.5 ,]    

## plots and outputs (examples)
# Median Fmsy
eqsim_plot_range(hom_example.scenario, type="median")
# Mean Fmsy
eqsim_plot_range(hom_example.scenario, type="mean")
# Median SSBmsy
eqsim_plot_range(hom_example.scenario, type="ssb")
# all plots
eqsim_plot(hom_example.scenario, catch = TRUE)
eqsim_plot_range(hom_example.scenario , type="carmen")

# Write outputs and plots (examples)
write.csv(hom_example.scenario$rbp[hom_example.scenario$rbp[,1] == Fmsy ,] ,
          "outputs/Fmsy.example.csv")
write.csv(hom_example.scenario$rbp[hom_example.scenario$rbp[,1] == Ftarget ,],
          "outputs/Ftarget.example.csv")
pdf("figs/plot.example.pdf")
eqsim_plot_range(hom_example.scenario, type="carmen")
dev.off()

