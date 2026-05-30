# Load libraries
library(PBSmodelling)
library(devtools)
library(segmented)
library(ggplot2)
#install_github("flr/FLCore") # load the latest version
library(FLCore)
#install_github("wgmg/msy") # load the latest version
library(msy)

# Set BRP´s
Blim =100
Btrigger=136

## ----------- Scenario 1 -------------- ##
# Hockey-stick/Ricker/Buckland method, full SR time-series

# The simulated populations are projected forward 200yr for a range of F's values
# (total sims = 200 * rangeF) and the last 50yr are retained to compute the BRPs

#------------- Hockey-stick -------------------#
eqsr_plot(eqsr_Hockey, 1000, ggPlot=T) # S-R plot
hom_scenario1hockey <- eqsim_run (
                            eqsr_Hockey,
                            bio.years = c(2004,2014), # years to generate noise in wi (mat and M fixed from the assessment)
                            bio.const = FALSE,  # average maturity used (if TRUE)
                            sel.years = c(2004,2014), # noise in selection at age
                            sel.const = FALSE, # average selection used (if TRUE)
                            Fscan = seq(0, 0.5, len = 51), # range of Fvalues tested
                            Fcv = 0.25, # F assesment error -> default error WGMSYREF 2015
                            Fphi = 0.30, # autocorrelation in F error -> default acf WGMSYREF 2015
                            # SSBcv = # Spawning stock biomass error in the advisory year
                            rhologRec=FALSE, # A flag for recruitment autocorrelation. If FALSE (default) then not applied
                            # Blim=100,
                            # Bpa= ,
                            # Btrigger = 136, # applying a standard ICES HCR (if TRUE)
                            Nrun = 200, # number years to simulate
                            process.error = TRUE, # stochastic recruitment (TRUE) or mean recruitment
                            verbose = TRUE, # progress simulation bar
                            #recruitment.trim = c(3,-3), # two log-value clipping the extreme recruitment values
                            #extreme.trim=c(0.05,0.95)
                            )

#> names(hom_scenario1hockey)
# [1] "ibya"          "rbya"          "rby"           "rbp"
# [5] "Blim"          "Bpa"           "Refs"          "pProfile"
# [9] "id.sim"        "refs_interval" "Refs2"

# Reference points
t(hom_scenario1hockey$Refs2) # Simulation results

Fmsy = as.numeric(round(t(hom_scenario1hockey$Refs2[2,4]),2)) # set Fmsy
Ftarget = 0.11                                                # set user defined F

# check ranges
hom_scenario1hockey$rbp[hom_scenario1hockey$rbp[,1] == Ftarget ,] # ranges B and F at Ftarget
hom_scenario1hockey$rbp[hom_scenario1hockey$rbp[,1] == Fmsy ,]    # ranges B and F at Fmsy

#------------- Ricker ------------------#
eqsr_plot(eqsr_Ricker, 1000, ggPlot=T) # S-R plot
hom_scenario1ricker <- eqsim_run (
                            eqsr_Ricker,
                            bio.years = c(2004,2014), # years to generate noise in wi (mat and M fixed from the assessment)
                            bio.const = FALSE,  # average maturity used (if TRUE)
                            sel.years = c(2004,2014), # noise in selection at age
                            sel.const = FALSE, # average selection used (if TRUE)
                            Fscan = seq(0, 0.5, len = 51), # range of Fvalues tested
                            Fcv = 0.25, # F assesment error -> default error WGMSYREF 2015
                            Fphi = 0.30, # autocorrelation in F error -> default acf WGMSYREF 2015
                            # SSBcv = # Spawning stock biomass error in the advisory year
                            rhologRec=FALSE, # A flag for recruitment autocorrelation. If FALSE (default) then not applied
                            Blim=100,
                            # Bpa= ,
                            Btrigger = 148, # applying a standard ICES HCR (if TRUE)
                            Nrun = 200, # number years to simulate
                            process.error = TRUE, # stochastic recruitment (TRUE) or mean recruitment
                            verbose = TRUE, # progress simulation bar
                            #recruitment.trim = c(3,-3), # two log-value clipping the extreme recruitment values
                            #extreme.trim=c(0.05,0.95)
                            )

# Reference points
t(hom_scenario1ricker$Refs2) # Simulation results

Fmsy = as.numeric(round(t(hom_scenario1ricker$Refs2[2,4]),2)) # set Fmsy
Ftarget = 0.11                                                # set user defined F

# check ranges
hom_scenario1ricker$rbp[hom_scenario1ricker$rbp[,1] == Ftarget ,] # ranges B and F at Ftarget
hom_scenario1ricker$rbp[hom_scenario1ricker$rbp[,1] == Fmsy ,]    # ranges B and F at Fmsy

#--------------- Buckland -------------------#
eqsr_plot(eqsr_Buckland, 1000, ggPlot=T)
hom_scenario1buck <- eqsim_run (
                            eqsr_Buckland,
                            bio.years = c(2004,2014), # years to generate noise in wi (mat and M fixed from the assessment)
                            bio.const = FALSE,  # average maturity used (if TRUE)
                            sel.years = c(2004,2014), # noise in selection at age
                            sel.const = FALSE, # average selection used (if TRUE)
                            Fscan = seq(0, 0.5, len = 51), # range of Fvalues tested
                            Fcv = 0.25, # F assesment error -> default error WGMSYREF 2015
                            Fphi = 0.30, # autocorrelation in F error -> default acf WGMSYREF 2015
                            # SSBcv = # Spawning stock biomass error in the advisory year
                            rhologRec=FALSE, # A flag for recruitment autocorrelation. If FALSE (default) then not applied
                            Blim=100,
                            # Bpa= ,
                            Btrigger = 127 , # applying a standard ICES HCR (if TRUE)
                            Nrun = 200, # number years to simulate
                            process.error = TRUE, # stochastic recruitment (TRUE) or mean recruitment
                            verbose = TRUE, # progress simulation bar
                            #recruitment.trim = c(3,-3), # two log-value clipping the extreme recruitment values
                            #extreme.trim=c(0.05,0.95)
                            )
# Reference points
t(hom_scenario1buck$Refs2) # Simulation results

Fmsy = as.numeric(round(t(hom_scenario1buck$Refs2[2,4]),2)) # set Fmsy
Ftarget = 0.11                                              # set user defined F

# check ranges
hom_scenario1buck$rbp[hom_scenario1buck$rbp[,1] == Ftarget ,] # ranges B and F at Ftarget
hom_scenario1buck$rbp[hom_scenario1buck$rbp[,1] == Fmsy ,]    # ranges B and F at Fmsy

#------------ Hockey-Stick forced breakpoint=136 ---------#
hockey2  <- function(ab, ssb) log(ifelse(ssb >= 136 , ab$a * 136 , ab$a * ssb))
eqsr_Hockey2<-eqsr_fit(hom,nsamp=1000,models = "hockey2")
eqsr_plot(eqsr_Hockey2, 1000, ggPlot=T)

hom_scenario1hockey2 <- eqsim_run (
                            eqsr_Hockey2,
                            bio.years = c(2004,2014), # years to generate noise in wi (mat and M fixed from the assessment)
                            bio.const = FALSE,  # average maturity used (if TRUE)
                            sel.years = c(2004,2014), # noise in selection at age
                            sel.const = FALSE, # average selection used (if TRUE)
                            Fscan = seq(0, 0.5, len = 51), # range of Fvalues tested
                            Fcv = 0.25, # F assesment error -> default error WGMSYREF 2015
                            Fphi = 0.30, # autocorrelation in F error -> default acf WGMSYREF 2015
                            # SSBcv = # Spawning stock biomass error in the advisory year
                            rhologRec=FALSE, # A flag for recruitment autocorrelation. If FALSE (default) then not applied
                            Blim=100,
                            # Bpa= ,
                            #Btrigger =136, # applying a standard ICES HCR (if TRUE)
                            Nrun = 200, # number years to simulate
                            process.error = TRUE, # stochastic recruitment (TRUE) or mean recruitment
                            verbose = TRUE, # progress simulation bar
                            #recruitment.trim = c(3,-3), # two log-value clipping the extreme recruitment values
                            #extreme.trim=c(0.05,0.95)
                            )

# Reference points
t(hom_scenario1hockey2$Refs2) # Simulation results

Fmsy = as.numeric(round(t(hom_scenario1hockey2$Refs2[2,4]),2)) # set Fmsy
Ftarget = 0.11                                                # set user defined F
Fp.5 = as.numeric(round(t(hom_scenario1hockey2$Refs2[1,1]),2)) # set F p.0.5

# check ranges
hom_scenario1hockey2$rbp[hom_scenario1hockey2$rbp[,1] == Ftarget ,] # ranges B and F at Ftarget
hom_scenario1hockey2$rbp[hom_scenario1hockey2$rbp[,1] == Fmsy ,]   # ranges B and F at Fmsy
hom_scenario1hockey2$rbp[hom_scenario1hockey2$rbp[,1] == Fp.5 ,]     # ranges B and F at F.5



############## plots and outputs (examples) ################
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

# Reference points
t(hom_scenario1$refs_interval)
t(hom_scenario1$Refs)
t(hom_scenario1$Refs2)

write.csv(t(hom_scenario2$Refs), "outputs/Scenario2.results.csv")
write.csv(t(hom_scenario2$refs_interval),"outputs/Scenario2.FMSY.csv")

