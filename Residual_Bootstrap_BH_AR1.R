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
load(file.path(path, "FLStock.RData")) # loading the data (see EqSim script)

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
# 2. Ajuste inicial (Beverton-Holt AR1)
# ==============================

model(sr) <- bevholtAR1()
fit0_ar1 <- fmle(sr)
print(fit0_ar1)


a0   <- fit0_ar1@params["a"]
b0   <- fit0_ar1@params["b"]
rho0 <- fit0_ar1@params["rho"] 

# ==============================
# 3. BOOTSTRAP RESIDUAL PARA AR(1)
# ==============================

innovaciones <- na.omit(as.vector(residuals(fit0_ar1)))
B <- 2000 
a_vals   <- numeric(B)
b_vals   <- numeric(B)
rho_vals <- numeric(B)

a_last   <- as.numeric(a0)
b_last   <- as.numeric(b0)
rho_last <- as.numeric(rho0)

set.seed(1234)

for (i in 1:B) {
  cat("Iteración", i, "\n")
  w <- sample(innovaciones, size = length(years), replace = TRUE)
  eps <- numeric(length(w))
  eps <- w / sqrt(1 - rho_last^2) 
  
  for (t in 2:length(w)) {
    eps[t] <- rho_last * eps[t-1] + w[t]
  }

  boot_rec <- as.vector(fitted(fit0_ar1)) * exp(eps)
  
  sr_boot <- sr
  rec(sr_boot) <- FLQuant(boot_rec, dimnames = list(year = years))
  
  fit_i <- try(fmle(sr_boot, 
                    start = list(a = a0 * runif(1, 0.8, 1.2), b = b0 * runif(1, 0.8, 1.2), rho = rho0 * runif(1, 0.8, 1.2)), # Volvemos al origen para evitar arrastre
                    control = list(maxit = 1000, reltol = 1e-8)), # Más precisión
               silent = TRUE)
  
  if(!inherits(fit_i, "try-error")){
    a_vals[i]   <- as.numeric(params(fit_i)["a"])
    b_vals[i]   <- as.numeric(params(fit_i)["b"])
    rho_vals[i] <- as.numeric(params(fit_i)["rho"])
    
    cat("Iteración", i, ": a =", round(a_vals[i], 0), "\n")
  } else {
    a_vals[i] <- b_vals[i] <- rho_vals[i] <- NA
    cat("Iteración", i, ": Falla convergencia\n")
  }
} 

# ==============================
# 4. RESULTADOS Y ESTADÍSTICOS
# ==============================

results_ar1 <- data.frame(
  a = a_vals, 
  b = b_vals, 
  rho = rho_vals
) %>% drop_na()

tabla_stats_ar1 <- data.frame(
  Parametro = c("a (Productivity)", "b (Saturation)", "rho (Autocorrelation)"),
  Estimacion_Original = c(a0, b0, rho0),
  Mediana_Boot = c(median(results_ar1$a), median(results_ar1$b), median(results_ar1$rho)),
  IC_2.5 = c(quantile(results_ar1$a, 0.025), quantile(results_ar1$b, 0.025), quantile(results_ar1$rho, 0.025)),
  IC_97.5 = c(quantile(results_ar1$a, 0.975), quantile(results_ar1$b, 0.975), quantile(results_ar1$rho, 0.975))
)

print(tabla_stats_ar1)

# ==============================
# 5. GRÁFICOS
# ==============================

# Histograma de a
ggplot(results_ar1, aes(x = a)) +
  geom_histogram(bins = 40, alpha = 0.6) +
  geom_vline(xintercept = a0, color = "red", linewidth = 1) +
  theme_bw() +
  ggtitle("Bootstrap distribution of the parameter a (BH-AR(1))")

# Histograma de b
ggplot(results_ar1, aes(x = b)) +
  geom_histogram(bins = 40, alpha = 0.6) +
  geom_vline(xintercept = b0, color = "red", linewidth = 1) +
  theme_bw() +
  ggtitle("Bootstrap distribution of the parameter b (BH-AR(1))")


ggplot(results_ar1, aes(x = rho)) +
  geom_histogram(bins = 40, fill = "seagreen", alpha = 0.6) +
  geom_vline(xintercept = rho0, color = "red", linewidth = 1) +
  labs(title = "Bootstrap distribution of the parameter rho (BH-AR(1))") +
  theme_bw()
