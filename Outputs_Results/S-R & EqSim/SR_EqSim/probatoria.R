load("bevholt_ex.RData")
library(bbmle)
a<-rssb
bevholt = function(S, a, b) {
  S * a/(b + S)
}

ricker=function(S, a, b) {
  S * exp(a-(S/b))
}

par(las = 1, bty = "l")
plot(r ~ ssb, ylim=c(0,max(r)),xlim=c(0,max(ssb)),data = rssb)
maxY <- max(rssb$r)
curve(bevholt(x, a = maxY, b = maxY), from=0, add = TRUE)


nls(r ~ bevholt(ssb, a, b), start = list(a = maxY, b = maxY), data = rssb)
#If we use bbmle::mle2 it might be a little more robust, but we still run into convergence failures
fit2 <- mle2(r ~ dnorm(mean = bevholt(ssb, a, b), sd = sqrt(r.w^2 + ssb.sd^2)), data = rssb, 
             start = list(a = maxY, b = maxY, logsd = 0), control=list(maxit=10000))
coef(fit2)

nls(r ~ ricker(ssb, a, b), start = list(a = maxY, b = maxY), data = rssb)
#If we use bbmle::mle2 it might be a little more robust, but we still run into convergence failures
fit3 <- mle2(r ~ dnorm(mean = ricker(ssb, a, b), sd = sqrt(r.w^2 + ssb.sd^2)), data = rssb, 
             start = list(a = maxY, b = maxY, logsd = 0), control=list(maxit=10000))
