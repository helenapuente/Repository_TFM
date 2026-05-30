library(FLCore)
library(FLSRTMB)
library(ggplot2)
library(tidyverse)
library(openxlsx)

# ==============================
# 1. Cargamos los datos
# ==============================

rm(list=ls())
getwd()
setwd("C:/Users/Hele/Documents")
path <- "C:/Users/Hele/Documents/TFM/OutputsSS3/tables"
load(file.path(path, "FLStock.RData"))  # loading the data (see EqSim script)

sr <- FLSR(rec = rec(hom), ssb = ssb(hom))
# fijamos el SPR0 (biomasa reproductora total que un solo recluta produciría a lo largo de toda su vida)
pesos <- iterMeans(stock.wt(hom))
madurez <- iterMeans(mat(hom))
m_natural <- iterMeans(m(hom))

# supervivencia acumulada por edad (S = exp(-M))
n_edades <- dim(hom)[1]
surv <- exp(-cumsum(c(0, m_natural[1:(n_edades-1)])))

# SPR0 es la suma de (Supervivencia * Peso * Madurez)
spr0_val <- sum(surv * pesos * madurez)

years <- 1992:2024

# ==============================
# 2. Ajuste inicial (BH)
# ==============================

model(sr) <- bevholt()
fit0 <- srrTMB(sr, spr0=spr0_val)  
print(fit0)

# Parámetros iniciales
a0 <- fit0@params["a"]; a0
b0 <- fit0@params["b"]; b0


# ==============================
# 3. BOOTSTRAP RESIDUAL
# ==============================

# Residuos lognormales
resid0 <- residuals(fit0)
B <- 2000   # nº de réplicas bootstrap
a_vals <- numeric(B)
b_vals <- numeric(B)

set.seed(1234)

for (i in 1:B) {
  eps <- sample(as.vector(resid0), replace = TRUE) # muestreo de residuos
  boot_rec <- fitted(fit0) * exp(eps)  # vector de reclutamientos simulados
  
  sr_boot <- sr
  rec(sr_boot) <- FLQuant(boot_rec, dimnames=list(year=years)) # creamos un nuevo FLQuant
  
  fit_i <- try(srrTMB(sr_boot, spr0=spr0_val), silent = TRUE)
  if(inherits(fit_i, "try-error")) {
    a_vals[i] <- NA
    b_vals[i] <- NA
  } else {
    a_vals[i] <- fit_i@params["a"]
    b_vals[i] <- fit_i@params["b"]
  }
} 

# ==============================
# 4. RESULTADOS
# ==============================

summary(a_vals)
summary(b_vals)

# eliminamos NAs
A <- a_vals[!is.na(a_vals)]
Bv <- b_vals[!is.na(b_vals)]

results <- data.frame(a = A, b = Bv); results

# ==============================
# 5. GRÁFICOS
# ==============================

# Histograma de a
ggplot(results, aes(x = a)) +
  geom_histogram(bins = 40, alpha = 0.6) +
  geom_vline(xintercept = a0, color = "red", linewidth = 1) +
  theme_bw() +
  ggtitle("Bootstrap distribution of the parameter a (BH)")

# Histograma de b
ggplot(results, aes(x = b)) +
  geom_histogram(bins = 40, alpha = 0.6) +
  geom_vline(xintercept = b0, color = "red", linewidth = 1) +
  theme_bw() +
  ggtitle("Bootstrap distribution of the parameter b (BH)")


# Calculamos percentiles para el intervalo de confianza al 95%
tabla_stats <- data.frame(
  Parametro = c("a (Productivity)", "b (Saturation)"),
  Estimacion_Original = c(a0, b0),
  Mediana_Boot = c(median(results$a), median(results$b)),
  IC_2.5 = c(quantile(results$a, 0.025), quantile(results$b, 0.025)),
  IC_97.5 = c(quantile(results$a, 0.975), quantile(results$b, 0.975))
)

print(tabla_stats)
