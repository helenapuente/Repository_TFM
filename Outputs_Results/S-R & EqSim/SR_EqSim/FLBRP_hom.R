#FLS.R - DESC
# FLS.R

# Copyright 2015 Iago Mosqueira. Distributed under the GPL 2.
# Maintainer: Iago Mosqueira, JRC
# Soundtrack:
# Notes:

library(FLCore)

# We have the result of an stock assesment (using VPA) in ple4

# and now want to fit an stock-recruitment relationship

rec(hom)

ssb(hom)

# We can convert and FLStock into an FLSR
data(ple4)
p4srple <- as.FLSR(ple4)
p4sr <- as.FLSR(hom)

summary(p4sr)

# As recruitts are of age=1, the lag between ssb and rec is also 1

rec(p4sr)

ssb(p4sr)

plot(ssb(p4sr), rec(p4sr))
plot(ssb(p4srple), rec(p4srple))
# To fit a model, we need to select a functional form

model(p4sr) <- ricker()

# so p4sr is all set up

# model formula
model(p4sr)

# log-likelihood function
logl(p4sr)

# initial values function
initial(p4sr)

# and ouputs: params
params(p4sr)

# Fitting thorugh MLE

p4sr <- fmle(p4sr)

# gives us some results, not too good

summary(p4sr)

plot(p4sr)

# default method is Nelder-Mead

p4sr <- fmle(p4sr, method='L-BFGS-B')


# The nhser dataset is perfect for FLSR

data(nsher)

plot(ssb(nsher), rec(nsher))


# There are also other SR models to choose from
bevholt()

shepherd()

cushing()

geomean()

segreg()

rickerSV()

bevholtSV()

shepherdSV()

bevholtAR1()

# Let's try ricker
homsr<-as.FLSR(hom)
model(homsr) <- 'ricker'

homri <- fmle(homsr)

# and then bevholt

model(homsr) <- 'segreg'

homseg <- fmle(homsr)

# and compare the fits

plot(homri)

plot(homseg)

# ... using AIC

AIC(homri)

AIC(homseg)


# or Schwarz's Bayesian Information Criterion

BIC(homri)

BIC(homseg)


# Predict recruitments using predict()

predict(homri, ssb=FLQuant(seq(185000, 350000, length=10)))


# Profile the likelihood to check the fit

profile(homri)

profile(p4sr)


# Fix some parameters, e.g. steepness

model(p4sr) <- bevholtSV

p4srfix <- fmle(p4sr, fixed = list(s = 0.8))

plot(p4srfix)

params(p4srfix)


# Other outputs include the covariance matrix
vcov(homri)

# from which we can derive a correlation matrix
cov2cor(vcov(homri)[,,1])


# Bootstrapping

niter <- 10

model(p4sr) <- ricker

p4sr <- fmle(p4sr)

res.boot <- sample(c(residuals(p4sr)), niter * dims(p4sr)$year, replace=T)

p4sb <- propagate(p4sr, niter)

rec(p4sb) <- rec(p4sb) * exp(res.boot)

p4sb <- fmle(p4sb)

params(p4sb)

plot(rec(p4sb))

plot(fitted(p4sb))




# FLBRP.R - DESC
# FLBRP.R

# Copyright 2003-2013 FLR Team. Distributed under the GPL 2 or later
# Maintainer: Iago Mosqueira, JRC
# $Id: $

library(FLBRP)

# Load the example FLStock object from FLCore


# Create the corresponding FLBRP object
###
p4brp <- FLBRP(hom)

summary(p4brp)

# The FLBRP class has information on

# selection Patterns
catch.sel(p4brp)
discards.sel(p4brp) 

ggplot(discards.sel(p4brp), aes( age, data))+geom_point()
ggplot(catch.sel(p4brp), aes( age, data))+geom_point()

# mass-at-age
stock.wt(p4brp)
catch.wt(p4brp)
discards.wt(p4brp)

# biological parameters
m(p4brp)
mat(p4brp)

# selectivity
xyplot(data~age,data=catch.sel(p4brp),type=c('l', 'p'), main="Selectivity")

# and other quantities by age
xyplot(data~age|qname, data=FLQuants(sel=catch.sel(p4brp),
                                     dsel=discards.sel(p4brp), swt=stock.wt(p4brp),
                                     cwt =catch.wt(p4brp), mat= mat(p4brp), m = m(p4brp)),
       type="l",scale="free")


# we have not provided a SR relationship
# so analyses wll be per-recruit

# All *.obs slots hold the observations from FLStock
fbar.obs(p4brp)

# Once an FLBRP object has been created then equilibrium
# quantities can be estimated

# we estimate equilibrium quantities
####
p4brp <- brp(p4brp)


# and a set of equilibirum quantities for a range of F values

# fishing mortality 
fbar(p4brp)# f 0-4 by 0.04
harvest(p4brp)

# abundance-at-age
stock.n(p4brp)

# catch-at-age
catch.n(p4brp)

# plus some age-aggregated values
yield.hat(p4brp)

# mean recruitment
rec.hat(p4brp)

# and we get a table of reference points
refpts(p4brp)

plot(refpts(p4brp))
# In this case, Fmsy is the same as Fmax, since the assumed stock recruitment
# relationship is mean recruitment

refpts(p4brp)[c('msy', ('fmax')), ]

# Thus plotting the reference points ans expected quantities
plot(p4brp)

# The derived reference points would be used to compare the fishing mortality (from Fbar) with the 
# reference point of choice.
fbar(hom)[,"2014"] 
refpts(p4brp)['f0.1','harvest']

# F/F0.1 ?
fbar(hom)[,"2014"]  / refpts(p4brp)['f0.1','harvest'] 
#!#!#!#!
# SR#!#!#!#!

# we can add a SR fitted model
#Recruitment is based on a stock recruitment relationship, which can be obtained by fitting to the historic time series
p4sr <- as.FLSR(hom, model="ricker")
p4sr <- fmle(p4sr)
#The fmle method fits the model specified in an FLModel object using MLE by minimizing the negative of the log-likelihood function
#sr =as.FLSR(ple4,model="bevholt")
#sr =fmle(sr,control=list(silent=TRUE))
plot(p4sr)
AIC(p4sr)
# and provide it when constructing FLBRP
#Then used with FLBRP to give the expected and/or equilibrium dynamics
p4brp <- FLBRP(hom, sr=p4sr)

model(p4brp)
params(p4brp)

# and we refit FLBRP
p4brp <- brp(p4brp)
plot(p4brp)+theme(legend.position="bottom")
# and see the difference in RPs
refpts(p4brp)

# and relationships
plot(p4brp)

# also with historical data
plot(p4brp, obs=TRUE)



#and the future stock parameters
ggplot(FLQuants(p4brp,"m","mat","stock.wt","catch.sel"))+
  geom_line(aes(age,data))+
  facet_wrap(~qname,scale="free_y")

#This can be done with an FLBRP object ensuring that projections,equilibrium dynamics and reference points are consistent.
stk=fwdWindow(hom,end=2025,p4brp)
###Projecting
#First projections are made for F and catch, later we show how a variety of HCRs can be simulated.
#Simulate fishing at F0.1, first create an FLQuant with the target Fs

F0.1=FLQuant(refpts(p4brp)["f0.1","harvest",drop=T],   dimnames=list(year=2015:2025))

#♠Then project forward, note that sr is also required and that recruitment is determininistic.

stk=fwdWindow(hom,end=2025,p4brp)

stk=fwd(p4brp,f=F0.1,sr=p4sr)

plot(FLStocks("Historic"=hom,"F0.1"=stk))

#Projection can be made for a range of Fs i.e. alternative


# ITERATIONS

# We can introduce variability in some quantities
# and see the effect on estimated RPs

# add some noise on the natural mortality
p4brpi <- p4brp
m(p4brpi) <- rlnorm(100, m(p4brp), 0.3)

# calculate reference points
refpts(p4brpi) <- computeRefpts(p4brpi)

# take a look
refpts(p4brpi)

plot(refpts(p4brpi)[1:6, 1:5])

fbar(hom)

# EXERCIZE 01
# In ple4 make a sensitivity analysis on a range of M to see how it affects the estimation of the main
# reference points.
##################################################################################################################################################################################################################################################################################################################################################################################################################################################################
library(biodyn)
# Constant F Projection for a 20 year
# projection
hom20 <- stf(hom, nyear = 20)
#### SRR
homsr <- as.FLSR(hom)
model(homsr) <- ricker()
homsr <- fmle(homsr)
#### BRPs
hombrp <- FLBRP(hom, sr = homsr)
computeRefpts(hombrp)
hombrp <- brp(hombrp)
# Use F0.1 as fishing mortality target
F0.1 <- refpts(hombrp)["f0.1", "harvest", drop = T]
#### bug
ctrl <- fwdControl(data.frame(year = 2015:2035,
                              val = F0.1, quantity = "f"))
homF1 <- fwd(hom, ctrl = ctrl, sr = homsr)
plot(homF1)
ctrl <- fwdControl(data.frame(year = 2015:2035,
                              val = F0.1 * 0.5, quantity = "f"))
homF2 <- fwd(hom, ctrl = ctrl, sr = homsr)
ctrl <- fwdControl(data.frame(year = 2015:2035,val = F0.1 * 2, quantity = "f"))
homF3 <- fwd(hom, ctrl = ctrl, sr = albSR)
## Create an FlStock object
