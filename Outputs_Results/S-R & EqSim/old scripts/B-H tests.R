## ?? ## test BH with extra data point
data.test<-read.csv("test.csv",sep=";")
attach(data.test)
lmBH <- lm(1/r2 ~ 1/ssb, data=data.test)
# intercept = b/a; slope=1/a -> a = 1/slope: b = intercept/slope
svBH <- list(a = 1/(lmBH$coef[1]), b = lmBH$coef[2]/lmBH$coef[1])
srBevholt <- nls(r2 ~ a * ssb / (1 + b * ssb), data=data.test, start=svBH)
### ?? ##