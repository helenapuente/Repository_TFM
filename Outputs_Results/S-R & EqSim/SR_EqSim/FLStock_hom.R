##ADAPTING SCRIPTS JRC TO CARAPAU

help("FLStock-class")

class(hom)

slotNames(hom)

plot(hom)

name(hom)
desc(hom)
range(hom)
# FLStock.R - DESC
# FLStock.R

# Copyright 2013 FISHREG. Distributed under the GPL 2 or later
# Maintainer: FISHREG, JRC
# $Id: $

# Class structure
# load data from Plaice stocks in N Atlantic ICES area IV

library(FLCore)


help("FLStock-class")

class(hom)

slotNames(hom)

plot(hom)

name(hom)
desc(hom)
range(hom)

# catch =~ landings + discards
landings(hom) + discards(hom)

catch(hom)

catch(hom) <- landings(hom) + discards(hom)

# data & results

# *, *.n & *.wt
catch.n(hom)

quantSums(catch.n(hom)[,"2001",,,,] * catch.wt(hom)[,"2001",,,,])

catch(hom)[,"2001",,,,]

# m, m.spwn
m(hom) # natural mortality

m.spwn(hom) # fraction of the natural mortality ocurring before spawning

# harvest, harvest.spwn
harvest(hom)
harvest.spwn(hom)

# stock
stock(hom)
stock.n(hom)


# Methods
# hom

# Methods: computing discards, landings and catch
discards(hom) <- computeDiscards(hom)

# summary & plot
summary(hom)

plot(hom)

# transform

# window, [, qapply
# Check year range # window()

range(hom)
smallhom <- window(hom, start = 2009, end = 2014)

# Check new year range
range(smallhom)
plot(smallhom)

# SUBSET
temp <- hom[,c("2011", "2012", "2013", "20014")]
# or
temp <- hom[,as.character(2011:2014)]

# many FLQuant methods also available at this level
summary(propagate(hom, 10))

summary(hom[,'2000'])

summary(trim(hom, year=2000:2014))

summary(expand(hom, year=1957:2057))


# replace using logical values
#catch(hom)[[20]]<-99
plot(catch(hom))
#catch(hom)[catch(hom)==99] <- 100000
plot(catch(hom))

# summary of a FLStock
summary(hom)

# plot and FLStock
# the default
plot(hom)

# or individual parts
plot(stock(hom))
plot(stock(hom))
plot(landings(hom))

# Methods for usual computations

#METHODS rec = stock.n[rec.age=first.age,]
rec(hom)

#METHODS Calculate Spawning Stock Biomass (SSB)
# SSB = stock.n * exp(-F * F.spwn - M * M.spwn) * stock.wt * mat
ssb(hom)

object<-hom
colSums(object@stock.n * exp(-object@harvest *
                               object@harvest.spwn - object@m * object@m.spwn) *
          object@stock.wt * object@mat, na.rm = FALSE)

getMethod("ssb", "FLStock")

#METHODS Fbar = mean(F between fbar ages)
fbar(hom)
getMethod("fbar", "FLStock")

#METHODS fapex = max F per year
fapex(hom)

#METHODS ssbpurec = SSB per unit recruit
ssbpurec(hom)

#METHODS r = stock reproductive potential
r(hom)

#METHODS survprob = survival probabilities by year or cohort
survprob(hom)
survprob(hom, by ='cohort')
plot(survprob(hom))

#METHODS coercion
# as.FLSR
homSR<-as.FLSR(hom)
summary(homSR)

# METHODS convert to data frame
# entire FlStock
temp<-as.data.frame(hom)
summary(temp)

# or only some slots
as.data.frame(FLQuants(catch.n=catch.n(hom), stock.n=stock.n(hom)))

