library(FLCore)
library(ggplot2)
library(msy)
library(PBSmodelling)
library(devtools)
library(segmented)
library(dplyr)

rm(list=ls())
getwd()
setwd("C:/Users/Hele/Documents/TFM/OutputsSS3/tables")
load("FLStock.RData")

stk <- hom

runName <- "EqSim_Outputs" # (no spaces) Results and settings will be saved in a subfolder with this name (so make it descriptive)
## Save plots?
savePlots <- T

##~--------------------------------------------------------------------------
## Stock and assessment
stockName <- "HorseMackerel"     # Used only in plots (i.e. titles) and when saving data (i.e. file names)

# Get range info from FLStock object
ages <- range(stk)["min"]:range(stk)["max"]
years <- range(stk)["minyear"]:range(stk)["maxyear"]
meanFages <- c(range(stk)["minfbar"],range(stk)["maxfbar"])

## Uncertainty in final year of assessment
# need to specify these values if inputting an FLStock object
sigmaF <- 0.17 #NA                
sigmaSSB <- 0.14
# put the values!!

##~--------------------------------------------------------------------------
## Create matrix for reference points
refPts <- matrix(NA,nrow=1,ncol=9, dimnames=list("value",c("MSYBtrigger","5thPerc_SSBmsy","Bpa","Blim","Fpa","Flim", "Fp05","Fmsy_unconstr","Fmsy")))  # "Fmsy_unconstr" is the Fmsy value without any precautionary considerations (i.e. ignore 5% P(SSB<Blim))

## Enter Blim and Bpa value
refPts[,"Bpa"]  <- min(ssb(stk))  # Bloss for Type 6 stocks
refPts[, "Blim"] <- refPts[,"Bpa"]*exp(sigmaSSB*-1.645)

##~--------------------------------------------------------------------------
## Simulation settings
# Number of sims
noSims <- 2001                                # Choose a suitable number, final run should use at least 1000, test runs can be done with less to save time

# Which years (SSB years, not recruitment years) to exclude from the SRR fits 
rmSRRYrs <- c()                               # leave as 'c()' if the full time series is to be used (default)
# Autocorrelation in recruitment?
rhoRec <- TRUE                    
# default=F

## Weight at age and selectivity
numAvgYrsB <- 3                               # Number of recent years to use for WAA
bioConst   <- TRUE                            # Constant/average WAA (TRUE) or resampling from the years specified (FALSE)
numAvgYrsS <- 3                               # Number of recent years to use for selectivity
selConst   <- TRUE                            # Constant/average selectivity (TRUE) or resampling from the years specified (FALSE)

## Forecast error (see Guidance document for details on calculation of these values)
# F
cvF  <- 0.212                                 # Default = 0.212
phiF <-	0.423                                 # Default = 0.423
# SSB
cvSSB <- 0.14                                   # Default = 0

# Set working directory
setwd(path)
# create subfolder
shell(paste("md", runName, sep=" "))
setwd(paste(path,runName,"/",sep=""))

# year range
minYear <- range(stk)["minyear"]; maxYear <- range(stk)["maxyear"]


## FIT SRR
eqsr_Bevholt<-eqsr_fit(stk, noSims, models = c("Bevholt"))
eqsr_plot(eqsr_Bevholt)



###-------------------------------------------------------------------------------
## Run simulations
###-------------------------------------------------------------------------------


###-------------------------------------------------------------------------------
## Simuation 1 - get Flim
# Flim is derived from Blim by simulating the stock with Buckland S-R function with the point of inflection at Blim 
# Flim = the F that, in equilibrium, gives a 50% probability of SSB > Blim. 
# Note this simulation should be conducted with:
#  fixed F (i.e. without inclusion of a Btrigger)
#  without inclusion of assessment/advice errors. 

SIM_BevHoltAR1 <- eqsim_run(eqsr_Bevholt,  bio.years = c(2022,2024), bio.const = TRUE,
                            sel.years = c(2022,2024), sel.const = TRUE,
                            Fcv=0, Fphi=0, SSBcv=0,
                            rhologRec=rhoRec,
                            Btrigger = 0, Blim=refPts[,"Blim"],Bpa=refPts[,"Bpa"],
                            Nrun=200, Fscan = seq(0,1.0,len=101),verbose=T)

# save MSY and lim values
tmp1 <- t(SIM_BevHoltAR1$Refs2)
write.csv(tmp1, paste("EqSim_",stockName,"_BevHoltAR1_eqRes.csv",sep=""))
refPts[,"Flim"] <- tmp1["F50","catF"]
if (refPts[,"Flim"]<0.2) refPts[,"Flim"] <- round(refPts[,"Flim"],3) else refPts[,"Flim"] <- round(refPts[,"Flim"],2)

# Fpa is derived from Flim in the reverse of the way Bpa is derived from Blim. i.e.: 
#DM: not anymore, now Fpa=Fp05
#tmpFpa <- refPts[,"Flim"] * exp(-sigmaF * 1.645)
#if (tmpFpa<0.2) refPts[,"Fpa"] <- round(tmpFpa , 3) else refPts[,"Fpa"] <- round(tmpFpa , 2)

###-------------------------------------------------------------------------------
## Simulation 2a - get initial Fmsy
# FMSY should initially be calculated based on:
#     a constant F evaluation 
#     with the inclusion of stochasticity in population and exploitation 
#     as well as assessment/advice error. 
#     Appropriate SRRs should be specified (here using all 3)

SIM_All_noTrig <- eqsim_run(eqsr_Bevholt,  bio.years = c(2022,2024), bio.const = FALSE,
                            sel.years = c(2022,2024), sel.const = FALSE,
                            Fcv=cvF, Fphi=phiF, SSBcv=cvSSB,
                            rhologRec=rhoRec,
                            Btrigger = 0, Blim=refPts[,"Blim"],Bpa=refPts[,"Bpa"],
                            Nrun=200, Fscan = seq(0,1.0,len=101),verbose=T)

# save MSY and lim values
tmp2 <- t(SIM_All_noTrig$Refs2)
write.csv(tmp2, paste("EqSim_",stockName,"_AllnoTrig_eqRes_AR1.csv",sep=""))
Fmsy_tmp <- tmp2["medianMSY","lanF"]

# save Equilibrium plots
if (savePlots) x11()
eqsim_plot(SIM_All_noTrig,catch=TRUE)  
if (savePlots) savePlot(paste("06_",stockName,"_AllnoTrig_eqMSYplots_AR1.png"),type="png")
if (savePlots) dev.off()

# To ensure consistency between the precautionary and MSY frameworks, FMSY is not allowed to be above Fpa
refPts[,"Fmsy_unconstr"] <- Fmsy_tmp 
refPts[,"Fmsy"] <- Fmsy_tmp


###-------------------------------------------------------------------------------
## MSY Btrigger
refPts[,"MSYBtrigger"]  <- refPts[,"Bpa"]  

###-------------------------------------------------------------------------------
## Simulation 2b - get final Fmsy
# MSY Btrigger should be selected to safeguard against an undesirable or unexpected low SSB when fishing at FMSY
# The ICES MSY AR should be evaluated to check that the FMSY and MSY Btrigger combination adheres to precautionary considerations: 
#      in the long term, P(SSB<Blim)<5%
# The evaluation must include:
#      realistic assessment/advice error
#      stochasticity in population biology and fishery exploitation.
#      Appropriate SRRs should be specified (here using all 3)

SIM_All_Trig <- eqsim_run(eqsr_Bevholt,  bio.years = c(2022,2024), bio.const = FALSE,
                          sel.years = c(2022,2024), sel.const = FALSE,
                          Fcv=cvF, Fphi=phiF, SSBcv=cvSSB,
                          rhologRec=rhoRec,
                          Btrigger = refPts[,"MSYBtrigger"], Blim=refPts[,"Blim"],Bpa=refPts[,"Bpa"],
                          Nrun=200, Fscan = seq(0,1.0,len=101),verbose=T)

# save MSY and lim values
tmp3 <- t(SIM_All_Trig$Refs2)
write.csv(tmp3, paste("EqSim_",stockName,"_AllTrig_eqRes_AR1.csv",sep=""))
refPts[,"Fp05"] <- tmp3["F05","catF"]

# save Equilibrium plots
if (savePlots) x11()
eqsim_plot(SIM_All_Trig,catch=TRUE)  
if (savePlots) savePlot(paste("07_",stockName,"_AllTrig_eqMSYplots.png"),type="png")
if (savePlots) dev.off()

# If the precautionary criterion (FMSY < Fp.05) evaluated is not met, then FMSY should be reduced to  Fp.05. 
if (refPts[,"Fmsy"] > refPts[,"Fp05"]) {
  print("WHOAAA, Fmsy > Fp05!") # If Fmsy > Fp05, Fmsy = Fp05
  if (refPts[,"Fp05"]<0.2) refPts[,"Fmsy"] <- round(refPts[,"Fp05"],3) else refPts[,"Fmsy"] <- round(refPts[,"Fp05"],2)
} else {  
  if (refPts[,"Fmsy"]<0.2) refPts[,"Fmsy"] <- round(refPts[,"Fmsy"],3) else refPts[,"Fmsy"] <- round(refPts[,"Fmsy"],2) # Otherwise keep value from constant F simulation (which has been checked against Fpa)
}
if (refPts[,"Fp05"]<0.2) refPts[,"Fp05"] <- round(refPts[,"Fp05"],3) else refPts[,"Fp05"] <- round(refPts[,"Fp05"],2)  

# Fpa = Fp05
refPts[,"Fpa"] <- refPts[,"Fp05"]
if (refPts[,"Fmsy_unconstr"]<0.2) refPts[,"Fmsy_unconstr"] <- round(refPts[,"Fmsy_unconstr"],3) else refPts[,"Fmsy_unconstr"] <- round(refPts[,"Fmsy_unconstr"],2)  

#ICES rounding
refPts[,"Blim"] <- round(refPts[,"Blim"],0)
refPts[,"Bpa"] <- round(refPts[,"Bpa"],0)
refPts[,"5thPerc_SSBmsy"] <- round(refPts[,"5thPerc_SSBmsy"],0)
refPts[,"MSYBtrigger"] <- round(refPts[,"MSYBtrigger"],0)


###-------------------------------------------------------------------------------
## Save reference points
write.csv(refPts, paste(stockName,"_RefPts_BevholtAR1.csv",sep=""))
