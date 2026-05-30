library(FLCore)
library(ggplot2)
library(ggplotFL)
library(msy)
library(FLBRP)
library(FLSRTMB)
library(FLash)

rm(list=ls())
getwd()
setwd("C:/Users/Hele/Documents")
load("FLStock.RData")  # loading the data (see EqSim script)

# Beverton-Holt

sr_hom <- as.FLSR(hom, model = bevholt)
sr_hom <- fmle(sr_hom)
FLBRP(hom, sr = sr_hom)

computeRefpts(FLBRP(hom, sr = sr_hom))
# plots
plot(FLBRP(hom, sr = sr_hom), obs=TRUE)


# beverton-Holt Ar(1)
sr_hom <- as.FLSR(hom, model = bevholtAR1)
sr_hom <- fmle(sr_hom)
FLBRP(hom, sr = sr_hom)

computeRefpts(FLBRP(hom, sr = sr_hom))
# plots
plot(FLBRP(hom, sr = sr_hom), obs=TRUE)



