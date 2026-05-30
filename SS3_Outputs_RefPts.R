# In this script we re-run EqSim for the new SS3 outputs, first with the fixed steepness
# at h=0.55 (which we obtained previously as the "best" value in teh sensitivy analysis)
# and then letting the SS3 model estimate the steepness (we obtained h=0.6)
#pak::pkg_install("r4ss/r4ss")
#remotes::install_github("flr/ss3om")
library(r4ss)
library(FLCore)
library(ss3om)
library(ggplot2)
library(ggplotFL)
library(msy)

setwd("C:/Users/Hele/Documents/TFM")

# Modelo base
path <- "C:/Users/Hele/Documents/TFM/compare_assessments_all/model1/"
replist <- SS_output(dir=path, verbose=TRUE)
#SS_plots(replist)
replist$parameters["SR_BH_steep", "Value"] 


replist$derived_quants

stk <- readFLSss3(path)
summary(stk)


# Modelo con steepness h=0.55

path <- "C:/Users/Hele/Documents/TFM/compare_assessments_all/model2/"
replist2 <- SS_output(dir=path, verbose=TRUE)
#SS_plots(replist2)
replist2$parameters["SR_BH_steep", "Value"] 
# This model has a fixed steepness h=0.55

stk2 <- readFLSss3(path)
summary(stk2)


# Modelo con steepness estimada h=0.6

path <- "C:/Users/Hele/Documents/TFM/compare_assessments_all/model3/"
replist3 <- SS_output(dir=path, verbose=TRUE)
#SS_plots(replist3)
replist3$parameters["SR_BH_steep", "Value"] 
# The estimated steepness is 0.602753

stk3 <- readFLSss3(path)
summary(stk3)

stocks_comp <- FLStocks(
  Steepness_base = stk,
  Steepness_0.55 = stk2,
  Steepness_estimada = stk3
)
plot(stocks_comp)

################
###- EQSIM
################

# initial values of uncertainty
sigmaF <- 0.17                 
sigmaSSB <- 0.14
# forecast error
cvF  <- 0.212                                 # Default = 0.212
phiF <-	0.423                                 # Default = 0.423
# SSB
cvSSB <- 0                                    # Default = 0

stockName <-"HorseMackerel" 
noSims <- 2001


### --- A. USING BEVERTON-HOLT'S MODEL

#-------------------------------------------------------------------------------
#--- Calculating the reference points with the fixed steepness h=0.55

ages <- range(stk2)["min"]:range(stk2)["max"]
years <- range(stk2)["minyear"]:range(stk2)["maxyear"]


# Create a matrix for the reference points
refPts_0.55_BH <- matrix(NA,nrow=1,ncol=9, dimnames=list("value",c("MSYBtrigger","5thPerc_SSBmsy","Bpa","Blim","Fpa","Flim", "Fp05","Fmsy_unconstr","Fmsy")))  
refPts_0.55_BH[,"Bpa"]  <- min(ssb(stk2))  # Bloss for Type 6 stocks
refPts_0.55_BH[, "Blim"] <- refPts_0.55_BH[,"Bpa"]*exp(sigmaSSB*-1.645)

# fit S-R relationship (BevHolt)

eqsr_Buckland_0.55 <- eqsr_fit(stk2, noSims)
eqsr_Buckland_0.6 <- eqsr_fit(stk3, noSims)

eqsr_Bevholt_0.55<-eqsr_fit(stk2, noSims, models = c("Bevholt"))
eqsr_Bevholt_0.6<-eqsr_fit(stk3, noSims, models = c("Bevholt"))

eqsr_plot(eqsr_Bevholt_0.55)
eqsr_plot(eqsr_Bevholt_0.6)
eqsr_plot(eqsr_Buckland_0.55)
eqsr_plot(eqsr_Buckland_0.6)

# usar modelo hockey-stick ? preguntar a Hugo


## Simulation 1 - get Flim
SIM_1_0.55_BH <- eqsim_run(eqsr_Bevholt_0.55,  bio.years = c(2022,2024), bio.const = TRUE,
                            sel.years = c(2022,2024), sel.const = TRUE,
                            Fcv=0, Fphi=0, SSBcv=0,
                            rhologRec=F,
                            Btrigger = 0, Blim=refPts_0.55_BH[,"Blim"],Bpa=refPts_0.55_BH[,"Bpa"],
                            Nrun=200, Fscan = seq(0,1.0,len=101),verbose=T)
tmp1 <- t(SIM_1_0.55_BH$Refs2)
write.csv(tmp1, paste("EqSim_",stockName,"_SIM_1_0.55_BH.csv",sep=""))
refPts_0.55_BH[,"Flim"] <- tmp1["F50","catF"]
if (refPts_0.55_BH[,"Flim"]<0.2) refPts_0.55_BH[,"Flim"] <- round(refPts_0.55_BH[,"Flim"],3) else refPts_0.55_BH[,"Flim"] <- round(refPts_0.55_BH[,"Flim"],2)

## Simulation 2- get FMSY
SIM_2_0.55_BH <- eqsim_run(eqsr_Bevholt_0.55,  bio.years = c(2022,2024), bio.const = FALSE,
                            sel.years = c(2022,2024), sel.const = FALSE,
                            Fcv=cvF, Fphi=phiF, SSBcv=cvSSB,
                            rhologRec=F,
                            Btrigger = 0, Blim=refPts_0.55_BH[,"Blim"],Bpa=refPts_0.55_BH[,"Bpa"],
                            Nrun=200, Fscan = seq(0,1.0,len=101),verbose=T)

# save MSY and lim values
tmp2 <- t(SIM_2_0.55_BH$Refs2)
write.csv(tmp2, paste("EqSim_",stockName,"_SIM_2_0.55_BH.csv",sep=""))
Fmsy_tmp <- tmp2["medianMSY","lanF"]

refPts_0.55_BH[,"Fmsy_unconstr"] <- Fmsy_tmp 
refPts_0.55_BH[,"Fmsy"] <- Fmsy_tmp

refPts_0.55_BH[,"MSYBtrigger"]  <- refPts_0.55_BH[,"Bpa"]  # MSY Btrigger

## Simulation 3 - get final FMSY
SIM_3_0.55_BH <- eqsim_run(eqsr_Bevholt_0.55,  bio.years = c(2022,2024), bio.const = FALSE,
                          sel.years = c(2022,2024), sel.const = FALSE,
                          Fcv=cvF, Fphi=phiF, SSBcv=cvSSB,
                          rhologRec=F,
                          Btrigger = refPts_0.55_BH[,"MSYBtrigger"], Blim=refPts_0.55_BH[,"Blim"],Bpa=refPts_0.55_BH[,"Bpa"],
                          Nrun=200, Fscan = seq(0,1.0,len=101),verbose=T)

# save MSY and lim values
tmp3 <- t(SIM_3_0.55_BH$Refs2)
write.csv(tmp3, paste("EqSim_",stockName,"_SIM_3_0.55_BH.csv",sep=""))
refPts_0.55_BH[,"Fp05"] <- tmp3["F05","catF"]

if (refPts_0.55_BH[,"Fmsy"] > refPts_0.55_BH[,"Fp05"]) {
  print("WHOAAA, Fmsy > Fp05!") # If Fmsy > Fp05, Fmsy = Fp05
  if (refPts_0.55_BH[,"Fp05"]<0.2) refPts_0.55_BH[,"Fmsy"] <- round(refPts_0.55_BH[,"Fp05"],3) else refPts_0.55_BH[,"Fmsy"] <- round(refPts_0.55_BH[,"Fp05"],2)
} else {  
  if (refPts_0.55_BH[,"Fmsy"]<0.2) refPts_0.55_BH[,"Fmsy"] <- round(refPts_0.55_BH[,"Fmsy"],3) else refPts_0.55_BH[,"Fmsy"] <- round(refPts_0.55_BH[,"Fmsy"],2) # Otherwise keep value from constant F simulation (which has been checked against Fpa)
}
if (refPts_0.55_BH[,"Fp05"]<0.2) refPts_0.55_BH[,"Fp05"] <- round(refPts_0.55_BH[,"Fp05"],3) else refPts_0.55_BH[,"Fp05"] <- round(refPts_0.55_BH[,"Fp05"],2)  

# Fpa = Fp05
refPts_0.55_BH[,"Fpa"] <- refPts_0.55_BH[,"Fp05"]
if (refPts_0.55_BH[,"Fmsy_unconstr"]<0.2) refPts_0.55_BH[,"Fmsy_unconstr"] <- round(refPts_0.55_BH[,"Fmsy_unconstr"],3) else refPts_0.55_BH[,"Fmsy_unconstr"] <- round(refPts_0.55_BH[,"Fmsy_unconstr"],2)  

#ICES rounding
refPts_0.55_BH[,"Blim"] <- round(refPts_0.55_BH[,"Blim"],0)
refPts_0.55_BH[,"Bpa"] <- round(refPts_0.55_BH[,"Bpa"],0)
refPts_0.55_BH[,"5thPerc_SSBmsy"] <- round(refPts_0.55_BH[,"5thPerc_SSBmsy"],0)
refPts_0.55_BH[,"MSYBtrigger"] <- round(refPts_0.55_BH[,"MSYBtrigger"],0)

# save
write.csv(refPts_0.55_BH, paste(stockName,"_RefPts_0.55_BH.csv",sep=""))

# probar con el hockey-stick / segregBlim?


#--------------------------------------------------------------------------------



##--- Calculating the reference points with the estimated steepness h=0.6

ages <- range(stk3)["min"]:range(stk3)["max"]
years <- range(stk3)["minyear"]:range(stk3)["maxyear"]


# Create a matrix for the reference points
refPts_0.6_BH <- matrix(NA,nrow=1,ncol=8, dimnames=list("value",c("MSYBtrigger","Bpa","Blim","Fpa","Flim", "Fp05","Fmsy_unconstr","Fmsy")))  
refPts_0.6_BH[,"Bpa"]  <- min(ssb(stk3))  # Bloss for Type 6 stocks
refPts_0.6_BH[, "Blim"] <- refPts_0.6_BH[,"Bpa"]*exp(sigmaSSB*-1.645)





## Simulation 1 - get Flim
SIM_1_0.6_BH <- eqsim_run(eqsr_Bevholt_0.6,  bio.years = c(2022,2024), bio.const = TRUE,
                        sel.years = c(2022,2024), sel.const = TRUE,
                        Fcv=0, Fphi=0, SSBcv=0,
                        rhologRec=F,
                        Btrigger = 0, Blim=refPts_0.6_BH[,"Blim"],Bpa=refPts_0.6_BH[,"Bpa"],
                        Nrun=200, Fscan = seq(0,1.0,len=101),verbose=T)
tmp1 <- t(SIM_1_0.6_BH$Refs2)
write.csv(tmp1, paste("EqSim_",stockName,"_SIM_1_0.6_BH.csv",sep=""))
refPts_0.6_BH[,"Flim"] <- tmp1["F50","catF"]
if (refPts_0.6_BH[,"Flim"]<0.2) refPts_0.6_BH[,"Flim"] <- round(refPts_0.6_BH[,"Flim"],3) else refPts_0.6_BH[,"Flim"] <- round(refPts_0.6_BH[,"Flim"],2)

## Simulation 2- get FMSY
SIM_2_0.6_BH <- eqsim_run(eqsr_Bevholt_0.6,  bio.years = c(2022,2024), bio.const = FALSE,
                        sel.years = c(2022,2024), sel.const = FALSE,
                        Fcv=cvF, Fphi=phiF, SSBcv=cvSSB,
                        rhologRec=F,
                        Btrigger = 0, Blim=refPts_0.6_BH[,"Blim"],Bpa=refPts_0.6_BH[,"Bpa"],
                        Nrun=200, Fscan = seq(0,1.0,len=101),verbose=T)

# save MSY and lim values
tmp2 <- t(SIM_2_0.6_BH$Refs2)
write.csv(tmp2, paste("EqSim_",stockName,"_SIM_2_0.6_BH.csv",sep=""))
Fmsy_tmp <- tmp2["medianMSY","lanF"]

refPts_0.6_BH[,"Fmsy_unconstr"] <- Fmsy_tmp 
refPts_0.6_BH[,"Fmsy"] <- Fmsy_tmp

refPts_0.6_BH[,"MSYBtrigger"]  <- refPts_0.6_BH[,"Bpa"]  # MSY Btrigger

## Simulation 3 - get final FMSY
SIM_3_0.6_BH <- eqsim_run(eqsr_Bevholt_0.6,  bio.years = c(2022,2024), bio.const = FALSE,
                          sel.years = c(2022,2024), sel.const = FALSE,
                          Fcv=cvF, Fphi=phiF, SSBcv=cvSSB,
                          rhologRec=F,
                          Btrigger = refPts_0.6_BH[,"MSYBtrigger"], Blim=refPts_0.6_BH[,"Blim"],Bpa=refPts_0.6_BH[,"Bpa"],
                          Nrun=200, Fscan = seq(0,1.0,len=101),verbose=T)

# save MSY and lim values
tmp3 <- t(SIM_3_0.6_BH$Refs2)
write.csv(tmp3, paste("EqSim_",stockName,"_SIM_3_0.6_BH.csv",sep=""))
refPts_0.6_BH[,"Fp05"] <- tmp3["F05","catF"]

if (refPts_0.6_BH[,"Fmsy"] > refPts_0.6_BH[,"Fp05"]) {
  print("WHOAAA, Fmsy > Fp05!") # If Fmsy > Fp05, Fmsy = Fp05
  if (refPts_0.6_BH[,"Fp05"]<0.2) refPts_0.6_BH[,"Fmsy"] <- round(refPts_0.6_BH[,"Fp05"],3) else refPts_0.6_BH[,"Fmsy"] <- round(refPts_0.6_BH[,"Fp05"],2)
} else {  
  if (refPts_0.6_BH[,"Fmsy"]<0.2) refPts_0.6_BH[,"Fmsy"] <- round(refPts_0.6_BH[,"Fmsy"],3) else refPts_0.6_BH[,"Fmsy"] <- round(refPts_0.6_BH[,"Fmsy"],2) # Otherwise keep value from constant F simulation (which has been checked against Fpa)
}
if (refPts_0.6_BH[,"Fp05"]<0.2) refPts_0.6_BH[,"Fp05"] <- round(refPts_0.6_BH[,"Fp05"],3) else refPts_0.6_BH[,"Fp05"] <- round(refPts_0.6_BH[,"Fp05"],2)  

# Fpa = Fp05
refPts_0.6_BH[,"Fpa"] <- refPts_0.6_BH[,"Fp05"]
if (refPts_0.6_BH[,"Fmsy_unconstr"]<0.2) refPts_0.6_BH[,"Fmsy_unconstr"] <- round(refPts_0.6_BH[,"Fmsy_unconstr"],3) else refPts_0.6_BH[,"Fmsy_unconstr"] <- round(refPts_0.6_BH[,"Fmsy_unconstr"],2)  

#ICES rounding
refPts_0.6_BH[,"Blim"] <- round(refPts_0.6_BH[,"Blim"],0)
refPts_0.6_BH[,"Bpa"] <- round(refPts_0.6_BH[,"Bpa"],0)
refPts_0.6_BH[,"MSYBtrigger"] <- round(refPts_0.6_BH[,"MSYBtrigger"],0)

# save
write.csv(refPts_0.6_BH, paste(stockName,"_RefPts_0.6_BH.csv",sep=""))





### --- B. USING HOCKEY-STICK'S MODEL

#-------------------------------------------------------------------------------
#--- Calculating the reference points with the fixed steepness h=0.55

ages <- range(stk2)["min"]:range(stk2)["max"]
years <- range(stk2)["minyear"]:range(stk2)["maxyear"]

# Create a matrix for the reference points
refPts_0.55_segreg <- matrix(NA,nrow=1,ncol=8, dimnames=list("value",c("MSYBtrigger","Bpa","Blim","Fpa","Flim", "Fp05","Fmsy_unconstr","Fmsy")))  
refPts_0.55_segreg[,"Bpa"]  <- min(ssb(stk2))  # Bloss for Type 6 stocks
refPts_0.55_segreg[, "Blim"] <- refPts_0.55_segreg[,"Bpa"]*exp(sigmaSSB*-1.645)

# fit S-R relationship (Segreg)
noSims <- 2001

eqsr_Segreg_0.55<-eqsr_fit(stk2, noSims, models = c("Segreg"))
eqsr_Segreg_0.6<-eqsr_fit(stk3, noSims, models = c("Segreg"))

eqsr_plot(eqsr_Segreg_0.55)
eqsr_plot(eqsr_Segreg_0.6)


## Simulation 1 - get Flim
SIM_1_0.55_segreg <- eqsim_run(eqsr_Segreg_0.55,  bio.years = c(2022,2024), bio.const = TRUE,
                        sel.years = c(2022,2024), sel.const = TRUE,
                        Fcv=0, Fphi=0, SSBcv=0,
                        rhologRec=F,
                        Btrigger = 0, Blim=refPts_0.55_segreg[,"Blim"],Bpa=refPts_0.55_segreg[,"Bpa"],
                        Nrun=200, Fscan = seq(0,1.0,len=101),verbose=T)
tmp1 <- t(SIM_1_0.55_segreg$Refs2)
write.csv(tmp1, paste("EqSim_",stockName,"_SIM_1_0.55_segreg.csv",sep=""))
refPts_0.55_segreg[,"Flim"] <- tmp1["F50","catF"]
if (refPts_0.55_segreg[,"Flim"]<0.2) refPts_0.55_segreg[,"Flim"] <- round(refPts_0.55_segreg[,"Flim"],3) else refPts_0.55_segreg[,"Flim"] <- round(refPts_0.55_segreg[,"Flim"],2)

## Simulation 2- get FMSY
SIM_2_0.55_segreg <- eqsim_run(eqsr_Segreg_0.55,  bio.years = c(2022,2024), bio.const = FALSE,
                        sel.years = c(2022,2024), sel.const = FALSE,
                        Fcv=cvF, Fphi=phiF, SSBcv=cvSSB,
                        rhologRec=F,
                        Btrigger = 0, Blim=refPts_0.55_segreg[,"Blim"],Bpa=refPts_0.55_segreg[,"Bpa"],
                        Nrun=200, Fscan = seq(0,1.0,len=101),verbose=T)

# save MSY and lim values
tmp2 <- t(SIM_2_0.55_segreg$Refs2)
write.csv(tmp2, paste("EqSim_",stockName,"_SIM_2_0.55_segreg.csv",sep=""))
Fmsy_tmp <- tmp2["medianMSY","lanF"]

refPts_0.55_segreg[,"Fmsy_unconstr"] <- Fmsy_tmp 
refPts_0.55_segreg[,"Fmsy"] <- Fmsy_tmp

refPts_0.55_segreg[,"MSYBtrigger"]  <- refPts_0.55_segreg[,"Bpa"]  # MSY Btrigger

## Simulation 3 - get final FMSY
SIM_3_0.55_segreg <- eqsim_run(eqsr_Segreg_0.55,  bio.years = c(2022,2024), bio.const = FALSE,
                        sel.years = c(2022,2024), sel.const = FALSE,
                        Fcv=cvF, Fphi=phiF, SSBcv=cvSSB,
                        rhologRec=F,
                        Btrigger = refPts_0.55_segreg[,"MSYBtrigger"], Blim=refPts_0.55_segreg[,"Blim"],Bpa=refPts_0.55_segreg[,"Bpa"],
                        Nrun=200, Fscan = seq(0,1.0,len=101),verbose=T)

# save MSY and lim values
tmp3 <- t(SIM_3_0.55_segreg$Refs2)
write.csv(tmp3, paste("EqSim_",stockName,"_SIM_3_0.55_segreg.csv",sep=""))
refPts_0.55_segreg[,"Fp05"] <- tmp3["F05","catF"]

if (refPts_0.55_segreg[,"Fmsy"] > refPts_0.55_segreg[,"Fp05"]) {
  print("WHOAAA, Fmsy > Fp05!") # If Fmsy > Fp05, Fmsy = Fp05
  if (refPts_0.55_segreg[,"Fp05"]<0.2) refPts_0.55_segreg[,"Fmsy"] <- round(refPts_0.55_segreg[,"Fp05"],3) else refPts_0.55_segreg[,"Fmsy"] <- round(refPts_0.55_segreg[,"Fp05"],2)
} else {  
  if (refPts_0.55_segreg[,"Fmsy"]<0.2) refPts_0.55_segreg[,"Fmsy"] <- round(refPts_0.55_segreg[,"Fmsy"],3) else refPts_0.55_segreg[,"Fmsy"] <- round(refPts_0.55_segreg[,"Fmsy"],2) # Otherwise keep value from constant F simulation (which has been checked against Fpa)
}
if (refPts_0.55_segreg[,"Fp05"]<0.2) refPts_0.55_segreg[,"Fp05"] <- round(refPts_0.55_segreg[,"Fp05"],3) else refPts_0.55_segreg[,"Fp05"] <- round(refPts_0.55_segreg[,"Fp05"],2)  

# Fpa = Fp05
refPts_0.55_segreg[,"Fpa"] <- refPts_0.55_segreg[,"Fp05"]
if (refPts_0.55_segreg[,"Fmsy_unconstr"]<0.2) refPts_0.55_segreg[,"Fmsy_unconstr"] <- round(refPts_0.55_segreg[,"Fmsy_unconstr"],3) else refPts_0.55_segreg[,"Fmsy_unconstr"] <- round(refPts_0.55_segreg[,"Fmsy_unconstr"],2)  

#ICES rounding
refPts_0.55_segreg[,"Blim"] <- round(refPts_0.55_segreg[,"Blim"],0)
refPts_0.55_segreg[,"Bpa"] <- round(refPts_0.55_segreg[,"Bpa"],0)
refPts_0.55_segreg[,"MSYBtrigger"] <- round(refPts_0.55_segreg[,"MSYBtrigger"],0)

# save
write.csv(refPts_0.55_segreg, paste(stockName,"_RefPts_0.55_segreg.csv",sep=""))



#--------------------------------------------------------------------------------



##--- Calculating the reference points with the estimated steepness h=0.6

ages <- range(stk3)["min"]:range(stk3)["max"]
years <- range(stk3)["minyear"]:range(stk3)["maxyear"]


# Create a matrix for the reference points
refPts_0.6_segreg <- matrix(NA,nrow=1,ncol=8, dimnames=list("value",c("MSYBtrigger","Bpa","Blim","Fpa","Flim", "Fp05","Fmsy_unconstr","Fmsy")))  
refPts_0.6_segreg[,"Bpa"]  <- min(ssb(stk3))  # Bloss for Type 6 stocks
refPts_0.6_segreg[, "Blim"] <- refPts_0.6_segreg[,"Bpa"]*exp(sigmaSSB*-1.645)





## Simulation 1 - get Flim
SIM_1_0.6_segreg <- eqsim_run(eqsr_Segreg_0.6,  bio.years = c(2022,2024), bio.const = TRUE,
                       sel.years = c(2022,2024), sel.const = TRUE,
                       Fcv=0, Fphi=0, SSBcv=0,
                       rhologRec=F,
                       Btrigger = 0, Blim=refPts_0.6_segreg[,"Blim"],Bpa=refPts_0.6_segreg[,"Bpa"],
                       Nrun=200, Fscan = seq(0,1.0,len=101),verbose=T)
tmp1 <- t(SIM_1_0.6_segreg$Refs2)
write.csv(tmp1, paste("EqSim_",stockName,"_SIM_1_0.6_segreg.csv",sep=""))
refPts_0.6_segreg[,"Flim"] <- tmp1["F50","catF"]
if (refPts_0.6_segreg[,"Flim"]<0.2) refPts_0.6_segreg[,"Flim"] <- round(refPts_0.6_segreg[,"Flim"],3) else refPts_0.6_segreg[,"Flim"] <- round(refPts_0.6_segreg[,"Flim"],2)

## Simulation 2- get FMSY
SIM_2_0.6_segreg <- eqsim_run(eqsr_Segreg_0.6,  bio.years = c(2022,2024), bio.const = FALSE,
                       sel.years = c(2022,2024), sel.const = FALSE,
                       Fcv=cvF, Fphi=phiF, SSBcv=cvSSB,
                       rhologRec=F,
                       Btrigger = 0, Blim=refPts_0.6_segreg[,"Blim"],Bpa=refPts_0.6_segreg[,"Bpa"],
                       Nrun=200, Fscan = seq(0,1.0,len=101),verbose=T)

# save MSY and lim values
tmp2 <- t(SIM_2_0.6_segreg$Refs2)
write.csv(tmp2, paste("EqSim_",stockName,"_SIM_2_0.6_segreg.csv",sep=""))
Fmsy_tmp <- tmp2["medianMSY","lanF"]

refPts_0.6_segreg[,"Fmsy_unconstr"] <- Fmsy_tmp 
refPts_0.6_segreg[,"Fmsy"] <- Fmsy_tmp

refPts_0.6_segreg[,"MSYBtrigger"]  <- refPts_0.6_segreg[,"Bpa"]  # MSY Btrigger

## Simulation 3 - get final FMSY
SIM_3_0.6_segreg <- eqsim_run(eqsr_Segreg_0.6,  bio.years = c(2022,2024), bio.const = FALSE,
                       sel.years = c(2022,2024), sel.const = FALSE,
                       Fcv=cvF, Fphi=phiF, SSBcv=cvSSB,
                       rhologRec=F,
                       Btrigger = refPts_0.6_segreg[,"MSYBtrigger"], Blim=refPts_0.6_segreg[,"Blim"],Bpa=refPts_0.6_segreg[,"Bpa"],
                       Nrun=200, Fscan = seq(0,1.0,len=101),verbose=T)

# save MSY and lim values
tmp3 <- t(SIM_3_0.6_segreg$Refs2)
write.csv(tmp3, paste("EqSim_",stockName,"_SIM_3_0.6_segreg.csv",sep=""))
refPts_0.6_segreg[,"Fp05"] <- tmp3["F05","catF"]

if (refPts_0.6_segreg[,"Fmsy"] > refPts_0.6_segreg[,"Fp05"]) {
  print("WHOAAA, Fmsy > Fp05!") # If Fmsy > Fp05, Fmsy = Fp05
  if (refPts_0.6_segreg[,"Fp05"]<0.2) refPts_0.6_segreg[,"Fmsy"] <- round(refPts_0.6_segreg[,"Fp05"],3) else refPts_0.6_segreg[,"Fmsy"] <- round(refPts_0.6_segreg[,"Fp05"],2)
} else {  
  if (refPts_0.6_segreg[,"Fmsy"]<0.2) refPts_0.6_segreg[,"Fmsy"] <- round(refPts_0.6_segreg[,"Fmsy"],3) else refPts_0.6_segreg[,"Fmsy"] <- round(refPts_0.6_segreg[,"Fmsy"],2) # Otherwise keep value from constant F simulation (which has been checked against Fpa)
}
if (refPts_0.6_segreg[,"Fp05"]<0.2) refPts_0.6_segreg[,"Fp05"] <- round(refPts_0.6_segreg[,"Fp05"],3) else refPts_0.6_segreg[,"Fp05"] <- round(refPts_0.6_segreg[,"Fp05"],2)  

# Fpa = Fp05
refPts_0.6_segreg[,"Fpa"] <- refPts_0.6_segreg[,"Fp05"]
if (refPts_0.6_segreg[,"Fmsy_unconstr"]<0.2) refPts_0.6_segreg[,"Fmsy_unconstr"] <- round(refPts_0.6_segreg[,"Fmsy_unconstr"],3) else refPts_0.6_segreg[,"Fmsy_unconstr"] <- round(refPts_0.6_segreg[,"Fmsy_unconstr"],2)  

#ICES rounding
refPts_0.6_segreg[,"Blim"] <- round(refPts_0.6_segreg[,"Blim"],0)
refPts_0.6_segreg[,"Bpa"] <- round(refPts_0.6_segreg[,"Bpa"],0)
refPts_0.6_segreg[,"MSYBtrigger"] <- round(refPts_0.6_segreg[,"MSYBtrigger"],0)

# save
write.csv(refPts_0.6_segreg, paste(stockName,"_RefPts_0.6_segreg.csv",sep=""))



###------------------------------------------------------------------------


### --- C. USING SEGREGBLIM'S MODEL


#-------------------------------------------------------------------------------
#--- Calculating the reference points with the fixed steepness h=0.55

ages <- range(stk2)["min"]:range(stk2)["max"]
years <- range(stk2)["minyear"]:range(stk2)["maxyear"]

# Create a matrix for the reference points
refPts_0.55_SegregBlim <- matrix(NA,nrow=1,ncol=8, dimnames=list("value",c("MSYBtrigger","Bpa","Blim","Fpa","Flim", "Fp05","Fmsy_unconstr","Fmsy")))  
refPts_0.55_SegregBlim[,"Bpa"]  <- min(ssb(stk2))  # Bloss for Type 6 stocks
refPts_0.55_SegregBlim[, "Blim"] <- refPts_0.55_SegregBlim[,"Bpa"]*exp(sigmaSSB*-1.645)

# Model
SegregBlim_0.55  <- function(ab, ssb) log(ifelse(ssb >= refPts_0.55_SegregBlim[,"Blim"], ab$a * refPts_0.55_SegregBlim[,"Blim"], ab$a * ssb))


# fit S-R relationship (Segreg)
noSims <- 2001

eqsr_SegregBlim_0.55<-eqsr_fit(stk2, noSims, models = c("SegregBlim_0.55"))

eqsr_plot(eqsr_SegregBlim_0.55)



## Simulation 1 - get Flim
SIM_1_0.55_SegregBlim <- eqsim_run(eqsr_SegregBlim_0.55,  bio.years = c(2022,2024), bio.const = TRUE,
                               sel.years = c(2022,2024), sel.const = TRUE,
                               Fcv=0, Fphi=0, SSBcv=0,
                               rhologRec=F,
                               Btrigger = 0, Blim=refPts_0.55_SegregBlim[,"Blim"],Bpa=refPts_0.55_SegregBlim[,"Bpa"],
                               Nrun=200, Fscan = seq(0,1.0,len=101),verbose=T)
tmp1 <- t(SIM_1_0.55_SegregBlim$Refs2)
write.csv(tmp1, paste("EqSim_",stockName,"_SIM_1_0.55_SegregBlim.csv",sep=""))
refPts_0.55_SegregBlim[,"Flim"] <- tmp1["F50","catF"]
if (refPts_0.55_SegregBlim[,"Flim"]<0.2) refPts_0.55_SegregBlim[,"Flim"] <- round(refPts_0.55_SegregBlim[,"Flim"],3) else refPts_0.55_SegregBlim[,"Flim"] <- round(refPts_0.55_SegregBlim[,"Flim"],2)

## Simulation 2- get FMSY
SIM_2_0.55_SegregBlim <- eqsim_run(eqsr_SegregBlim_0.55,  bio.years = c(2022,2024), bio.const = FALSE,
                               sel.years = c(2022,2024), sel.const = FALSE,
                               Fcv=cvF, Fphi=phiF, SSBcv=cvSSB,
                               rhologRec=F,
                               Btrigger = 0, Blim=refPts_0.55_SegregBlim[,"Blim"],Bpa=refPts_0.55_SegregBlim[,"Bpa"],
                               Nrun=200, Fscan = seq(0,1.0,len=101),verbose=T)

# save MSY and lim values
tmp2 <- t(SIM_2_0.55_SegregBlim$Refs2)
write.csv(tmp2, paste("EqSim_",stockName,"_SIM_2_0.55_SegregBlim.csv",sep=""))
Fmsy_tmp <- tmp2["medianMSY","lanF"]

refPts_0.55_SegregBlim[,"Fmsy_unconstr"] <- Fmsy_tmp 
refPts_0.55_SegregBlim[,"Fmsy"] <- Fmsy_tmp

refPts_0.55_SegregBlim[,"MSYBtrigger"]  <- refPts_0.55_SegregBlim[,"Bpa"]  # MSY Btrigger

## Simulation 3 - get final FMSY
SIM_3_0.55_SegregBlim <- eqsim_run(eqsr_SegregBlim_0.55,  bio.years = c(2022,2024), bio.const = FALSE,
                               sel.years = c(2022,2024), sel.const = FALSE,
                               Fcv=cvF, Fphi=phiF, SSBcv=cvSSB,
                               rhologRec=F,
                               Btrigger = refPts_0.55_SegregBlim[,"MSYBtrigger"], Blim=refPts_0.55_SegregBlim[,"Blim"],Bpa=refPts_0.55_SegregBlim[,"Bpa"],
                               Nrun=200, Fscan = seq(0,1.0,len=101),verbose=T)

# save MSY and lim values
tmp3 <- t(SIM_3_0.55_SegregBlim$Refs2)
write.csv(tmp3, paste("EqSim_",stockName,"_SIM_3_0.55_SegregBlim.csv",sep=""))
refPts_0.55_SegregBlim[,"Fp05"] <- tmp3["F05","catF"]

if (refPts_0.55_SegregBlim[,"Fmsy"] > refPts_0.55_SegregBlim[,"Fp05"]) {
  print("WHOAAA, Fmsy > Fp05!") # If Fmsy > Fp05, Fmsy = Fp05
  if (refPts_0.55_SegregBlim[,"Fp05"]<0.2) refPts_0.55_SegregBlim[,"Fmsy"] <- round(refPts_0.55_SegregBlim[,"Fp05"],3) else refPts_0.55_SegregBlim[,"Fmsy"] <- round(refPts_0.55_SegregBlim[,"Fp05"],2)
} else {  
  if (refPts_0.55_SegregBlim[,"Fmsy"]<0.2) refPts_0.55_SegregBlim[,"Fmsy"] <- round(refPts_0.55_SegregBlim[,"Fmsy"],3) else refPts_0.55_SegregBlim[,"Fmsy"] <- round(refPts_0.55_SegregBlim[,"Fmsy"],2) # Otherwise keep value from constant F simulation (which has been checked against Fpa)
}
if (refPts_0.55_SegregBlim[,"Fp05"]<0.2) refPts_0.55_SegregBlim[,"Fp05"] <- round(refPts_0.55_SegregBlim[,"Fp05"],3) else refPts_0.55_SegregBlim[,"Fp05"] <- round(refPts_0.55_SegregBlim[,"Fp05"],2)  

# Fpa = Fp05
refPts_0.55_SegregBlim[,"Fpa"] <- refPts_0.55_SegregBlim[,"Fp05"]
if (refPts_0.55_SegregBlim[,"Fmsy_unconstr"]<0.2) refPts_0.55_SegregBlim[,"Fmsy_unconstr"] <- round(refPts_0.55_SegregBlim[,"Fmsy_unconstr"],3) else refPts_0.55_SegregBlim[,"Fmsy_unconstr"] <- round(refPts_0.55_SegregBlim[,"Fmsy_unconstr"],2)  

#ICES rounding
refPts_0.55_SegregBlim[,"Blim"] <- round(refPts_0.55_SegregBlim[,"Blim"],0)
refPts_0.55_SegregBlim[,"Bpa"] <- round(refPts_0.55_SegregBlim[,"Bpa"],0)
refPts_0.55_SegregBlim[,"MSYBtrigger"] <- round(refPts_0.55_SegregBlim[,"MSYBtrigger"],0)

# save
write.csv(refPts_0.55_SegregBlim, paste(stockName,"_RefPts_0.55_SegregBlim.csv",sep=""))



#--------------------------------------------------------------------------------



##--- Calculating the reference points with the estimated steepness h=0.6

ages <- range(stk3)["min"]:range(stk3)["max"]
years <- range(stk3)["minyear"]:range(stk3)["maxyear"]


# Create a matrix for the reference points
refPts_0.6_SegregBlim <- matrix(NA,nrow=1,ncol=8, dimnames=list("value",c("MSYBtrigger","Bpa","Blim","Fpa","Flim", "Fp05","Fmsy_unconstr","Fmsy")))  
refPts_0.6_SegregBlim[,"Bpa"]  <- min(ssb(stk3))  # Bloss for Type 6 stocks
refPts_0.6_SegregBlim[, "Blim"] <- refPts_0.6_SegregBlim[,"Bpa"]*exp(sigmaSSB*-1.645)

SegregBlim_0.6  <- function(ab, ssb) log(ifelse(ssb >= refPts_0.6_SegregBlim[,"Blim"], ab$a * refPts_0.6_SegregBlim[,"Blim"], ab$a * ssb))

eqsr_SegregBlim_0.6<-eqsr_fit(stk3, noSims, models = c("SegregBlim_0.6"))
eqsr_plot(eqsr_SegregBlim_0.6)


## Simulation 1 - get Flim
SIM_1_0.6_SegregBlim <- eqsim_run(eqsr_SegregBlim_0.6,  bio.years = c(2022,2024), bio.const = TRUE,
                              sel.years = c(2022,2024), sel.const = TRUE,
                              Fcv=0, Fphi=0, SSBcv=0,
                              rhologRec=F,
                              Btrigger = 0, Blim=refPts_0.6_SegregBlim[,"Blim"],Bpa=refPts_0.6_SegregBlim[,"Bpa"],
                              Nrun=200, Fscan = seq(0,1.0,len=101),verbose=T)
tmp1 <- t(SIM_1_0.6_SegregBlim$Refs2)
write.csv(tmp1, paste("EqSim_",stockName,"_SIM_1_0.6_SegregBlim.csv",sep=""))
refPts_0.6_SegregBlim[,"Flim"] <- tmp1["F50","catF"]
if (refPts_0.6_SegregBlim[,"Flim"]<0.2) refPts_0.6_SegregBlim[,"Flim"] <- round(refPts_0.6_SegregBlim[,"Flim"],3) else refPts_0.6_SegregBlim[,"Flim"] <- round(refPts_0.6_SegregBlim[,"Flim"],2)

## Simulation 2- get FMSY
SIM_2_0.6_SegregBlim <- eqsim_run(eqsr_SegregBlim_0.6,  bio.years = c(2022,2024), bio.const = FALSE,
                              sel.years = c(2022,2024), sel.const = FALSE,
                              Fcv=cvF, Fphi=phiF, SSBcv=cvSSB,
                              rhologRec=F,
                              Btrigger = 0, Blim=refPts_0.6_SegregBlim[,"Blim"],Bpa=refPts_0.6_SegregBlim[,"Bpa"],
                              Nrun=200, Fscan = seq(0,1.0,len=101),verbose=T)

# save MSY and lim values
tmp2 <- t(SIM_2_0.6_SegregBlim$Refs2)
write.csv(tmp2, paste("EqSim_",stockName,"_SIM_2_0.6_SegregBlim.csv",sep=""))
Fmsy_tmp <- tmp2["medianMSY","lanF"]

refPts_0.6_SegregBlim[,"Fmsy_unconstr"] <- Fmsy_tmp 
refPts_0.6_SegregBlim[,"Fmsy"] <- Fmsy_tmp

refPts_0.6_SegregBlim[,"MSYBtrigger"]  <- refPts_0.6_SegregBlim[,"Bpa"]  # MSY Btrigger

## Simulation 3 - get final FMSY
SIM_3_0.6_SegregBlim <- eqsim_run(eqsr_SegregBlim_0.6,  bio.years = c(2022,2024), bio.const = FALSE,
                              sel.years = c(2022,2024), sel.const = FALSE,
                              Fcv=cvF, Fphi=phiF, SSBcv=cvSSB,
                              rhologRec=F,
                              Btrigger = refPts_0.6_SegregBlim[,"MSYBtrigger"], Blim=refPts_0.6_SegregBlim[,"Blim"],Bpa=refPts_0.6_SegregBlim[,"Bpa"],
                              Nrun=200, Fscan = seq(0,1.0,len=101),verbose=T)

# save MSY and lim values
tmp3 <- t(SIM_3_0.6_SegregBlim$Refs2)
write.csv(tmp3, paste("EqSim_",stockName,"_SIM_3_0.6_SegregBlim.csv",sep=""))
refPts_0.6_SegregBlim[,"Fp05"] <- tmp3["F05","catF"]

if (refPts_0.6_SegregBlim[,"Fmsy"] > refPts_0.6_SegregBlim[,"Fp05"]) {
  print("WHOAAA, Fmsy > Fp05!") # If Fmsy > Fp05, Fmsy = Fp05
  if (refPts_0.6_SegregBlim[,"Fp05"]<0.2) refPts_0.6_SegregBlim[,"Fmsy"] <- round(refPts_0.6_SegregBlim[,"Fp05"],3) else refPts_0.6_SegregBlim[,"Fmsy"] <- round(refPts_0.6_SegregBlim[,"Fp05"],2)
} else {  
  if (refPts_0.6_SegregBlim[,"Fmsy"]<0.2) refPts_0.6_SegregBlim[,"Fmsy"] <- round(refPts_0.6_SegregBlim[,"Fmsy"],3) else refPts_0.6_SegregBlim[,"Fmsy"] <- round(refPts_0.6_SegregBlim[,"Fmsy"],2) # Otherwise keep value from constant F simulation (which has been checked against Fpa)
}
if (refPts_0.6_SegregBlim[,"Fp05"]<0.2) refPts_0.6_SegregBlim[,"Fp05"] <- round(refPts_0.6_SegregBlim[,"Fp05"],3) else refPts_0.6_SegregBlim[,"Fp05"] <- round(refPts_0.6_SegregBlim[,"Fp05"],2)  

# Fpa = Fp05
refPts_0.6_SegregBlim[,"Fpa"] <- refPts_0.6_SegregBlim[,"Fp05"]
if (refPts_0.6_SegregBlim[,"Fmsy_unconstr"]<0.2) refPts_0.6_SegregBlim[,"Fmsy_unconstr"] <- round(refPts_0.6_SegregBlim[,"Fmsy_unconstr"],3) else refPts_0.6_SegregBlim[,"Fmsy_unconstr"] <- round(refPts_0.6_SegregBlim[,"Fmsy_unconstr"],2)  

#ICES rounding
refPts_0.6_SegregBlim[,"Blim"] <- round(refPts_0.6_SegregBlim[,"Blim"],0)
refPts_0.6_SegregBlim[,"Bpa"] <- round(refPts_0.6_SegregBlim[,"Bpa"],0)
refPts_0.6_SegregBlim[,"MSYBtrigger"] <- round(refPts_0.6_SegregBlim[,"MSYBtrigger"],0)

# save
write.csv(refPts_0.6_SegregBlim, paste(stockName,"_RefPts_0.6_SegregBlim.csv",sep=""))
















