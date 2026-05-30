library(FLCore)
library(ggplot2)
library(msy)
library(PBSmodelling)
library(devtools)
library(segmented)
library(dplyr)

rm(list=ls())
getwd()
setwd("C:/Users/Hele/Documents")
path <- "C:/Users/Hele/Documents/TFM/OutputsSS3/tables"
load(file.path(path, "tablesReport.RData"))
waca <- read.csv(file.path(path,"waca.csv"), header=TRUE)

year_range <- tabSummary$Year
age_range  <- 0:11


# Catch at age
catchatage <- t(tbl_catage$`_data` %>% select(`0`:`11`) %>% as.matrix())
colnames(catchatage) <- year_range
rownames(catchatage) <- age_range

catch.n <- FLQuant(catchatage, dimnames = list(age = rownames(catchatage),  year = colnames(catchatage)))

# Maturity at age
maturityatage <- t(tbl_mat$`_data` %>% select(`0`:`11`) %>% as.matrix())
colnames(maturityatage) <- year_range
rownames(maturityatage) <- age_range

mat <- FLQuant(maturityatage, dimnames = list(age = rownames(maturityatage),  year = colnames(maturityatage)))


# Natural mortality
natmort <- as.vector(t(tbl_natmort$`_data` %>% select(`0`:`11`)))
m_q <- FLQuant(NA, dimnames = list(age = age_range, year = year_range))
m_q[] <- natmort
m <- m_q


# Stock weight
stockweight <- t(tbl_west$`_data` %>% select(`0`:`11`) %>%  as.matrix())
colnames(stockweight) <- year_range
rownames(stockweight) <- age_range

stock.wt <- FLQuant(stockweight, dimnames = list(age = rownames(stockweight),  year = colnames(stockweight)))


# Catch weight

catchweight <- t(as.matrix(waca[, -1])) 
colnames(catchweight) <- year_range
rownames(catchweight) <- age_range
catch.wt <- FLQuant(catchweight, dimnames = list(age = rownames(catchweight), 
                                                      year = colnames(catchweight)))

# Stock total
stock <- t(tbl_natage$`_data` %>% select(`0`:`11`) %>% as.matrix())
colnames(stock) <- year_range
rownames(stock) <- age_range

stock.n <- FLQuant(stock, dimnames = list(age = rownames(stock),  year = colnames(stock)))


# F at age
fatage <- t(tbl_fatage$`_data` %>% select(`Age 0`:`Age 11`) %>% as.matrix())
colnames(fatage) <- year_range
rownames(fatage) <- age_range

harvest <- FLQuant(fatage, dimnames = list(age = rownames(fatage),  year = colnames(fatage)))

# F and M before spawning
# fixed at 0.04 (see reference)
#m.spwn(hom)       <- FLQuant(0.04, dimnames = dimnames(hom@stock.n))
m.spwn <- FLQuant(0, dimnames=list(age=age_range, year=year_range))
harvest.spwn <- m.spwn


hom <- FLStock(name = "Horse Mackerel",desc="created from SS3 output files", catch.n = catch.n,
               catch.wt = catch.wt, stock.n = stock.n, stock.wt = stock.wt, m = m, mat = mat,     
               harvest = harvest, harvest.spwn = harvest.spwn, m.spwn = m.spwn ) 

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


# set discards to 0 -> landings Wt and N as catches 
discards.wt(hom) <- catch.wt(hom)
discards.n(hom) <- 0
discards(hom) <- 0
units(discards.n(hom)) <- "10^3" 
units(discards.wt(hom)) <- "kg" 
landings.wt(hom) <- catch.wt(hom) 
landings.n(hom) <- catch.n(hom) 

# total catches (in tonnes) -> then landings as catches
catch_obs <- FLQuant(tabSummary$`catch input`, dimnames=list(year= year_range))
catch(hom) <- apply(catch.n(hom) * catch.wt(hom), 2, sum)
landings(hom)<-catch(hom)

#! sop check
sop <- catch_obs/catch(hom);sop

# total stock (in tonnes)
stock(hom) <- apply(stock.n(hom) * stock.wt(hom), 2, sum) * 1000
units(stock(hom)) <- "t"


## -- final settings
# Set plusgroup age
hom <- setPlusGroup(hom, plusgroup = max(age_range))

# Set fbar range ---- User defined
range(hom)[c("minfbar","maxfbar")] <- c(1,10)

# cleanup
rm(catch.n, catch.wt, catch_obs, sop, stock.n, m, mat, harvest, harvest.spwn, m.spwn)
summary(hom)

summary(tabSummary)

save(hom, file = "FLStock.RData")
