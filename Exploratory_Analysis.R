# Analisis exploratorio de los datos
library(ggplot2)
library(FLCore)
library(GGally)
library(openxlsx)
library(mgcv)
library(gratia)


rm(list=ls())
getwd()
setwd("C:/Users/Hele/Documents/TFM/")
datos <- read.xlsx("data_assessment.xlsx")
sum(is.na(datos))
summary(datos)
datos <- datos[-nrow(datos), ]

##-- Gráficos preliminares


ggplot(datos, aes(x = Year, y = Recruits)) +
  geom_line(color = "lightblue", linewidth = 1.2) +
  geom_point(color = "red4", size = 2) +
  scale_x_continuous(breaks = seq(min(datos$Year), max(datos$Year), by = 3)) +
  labs(title = "Time series of recruits",
       x = "Year",
       y = "Recruits") +
  theme_minimal() +
  theme(plot.title = element_text(hjust = 0.5, face = "bold"))

ggplot(datos, aes(x = Year, y = ssb)) +
  geom_line(color = "forestgreen", linewidth = 1.2) +
  geom_point(color = "orange", size = 2) +
  scale_x_continuous(breaks = seq(min(datos$Year), max(datos$Year), by = 3)) +
  labs(title = "Time series of SSB",
       x = "Year",
       y = "SSB") +
  theme_minimal() +
  theme(plot.title = element_text(hjust = 0.5, face = "bold"))

# SSB vs Reclutas (modelo lineal)
ggplot(datos, aes(x = ssb, y = Recruits)) +
  geom_point(color = "purple", size = 2.5, alpha = 0.7) +
  geom_smooth(method = "lm", color = "black", se = TRUE) +
  labs(title = "Scatterplot of SSB vs Recruitment with linear fit",
       x = "SSB",
       y = "Recruiment") +
  theme_classic() +
  theme(plot.title = element_text(hjust = 0.5, face = "bold"))

ggsave("exploratory_plot.png", width = 8, height = 5)

# El gráfico muestra una relación positiva débil entre la SSB y los Reclutas.
# Se observa alta dispersión de los datos (ruido ambiental), lo que indica que
# el reclutamiento no depende únicamente de la biomasa adulta, sino también de
# otros factores. El aumento de la incertidumbre (IC 95%) en niveles 
# altos de SSB sugiere escasez de observaciones en esos rangos.


##-- Modelos de regresión

# Modelo lineal
lm1 <- lm(Recruits ~ ssb, data = datos)
summary(lm1)
par(mfrow = c(2,2))
plot(lm1)

# El modelo lineal muestra una relación positiva entre SSB y reclutamiento,
# pero no es estadísticamente significativa (p > 0.05). La biomasa rep
# solo explica el 10% de la varibilidad (R^2 = 0.10), lo que sugiere que 
# factores externos u otros modelos (como Ricker o Beverton-Holt) podrían 
# describir mejor la dinámica de la especie.
# Residual standard error = 1,010,000: El error típico de las predicciones 
# es de un millón de reclutas. Dado que el rango de reclutas suele estar 
# entre 1 y 5 millones, el error es bastante grande.
# La mediana de los residuos (-221,616) es negativa y el Max (2.6M) es 
# mucho mayor que el Min (-1.4M), lo que indica que el modelo tiende a 
# subestimar los años de reclutamientos récord (hay valores extremos 
# positivos o outliers).

# Los gráficos de diagnóstico del modelo lineal simple muestran 
# desviaciones en la normalidad de los residuos y signos de 
# heterocedasticidad. Además, los puntos 5, 20 y 21 son atípicos
# y el punto 5 es casi influyente. Esto justifica el uso 
# de transformaciones logarítmicas o modelos GLM.

# Transformación logarítmica
ggplot(datos, aes(x = log(ssb), y = log(Recruits))) +
  geom_point() +
  geom_smooth(method = "lm") +
  labs(title = "Scatterplot of SSB vs Recruitment with log-log fit",
       x = "SSB",
       y = "Recruiment") +
  theme_minimal()

ggsave("loglog_plot.png", width = 8, height = 5)
# Se aplica transformación logarítmica en ambos ejes para
# estabilizar la varianza (homocedasticidad), reduce el peso de los años con
# reclutamientos atípicos que sesgaban el modelo lineal simple.


# Modelo lineal con transformación log-log
lm2 <- lm(log(Recruits) ~ log(ssb), data = datos)
summary(lm2)

# La transformación log-log mejora el ajuste del modelo, 
# entregando una relación positiva con una pendiente de 0.86. Aunque el 
# p-value=0.052 se sitúa ligeramente sobre el umbral crítico de 0.05, los 
# resultados sugieren una influencia biológica perceptible de la SSB 
# sobre el reclutamiento, con residuos más balanceados.


# Modelo GAM
gam1 <- gam(Recruits ~ s(ssb), data = datos, family = Gamma(link = "log"))
summary(gam1)
par(mfrow=c(2,2))
plot(gam1, shade = TRUE, residuals = TRUE)
gam.check(gam1)


draw(gam1, residuals = TRUE, rug = TRUE) +
  theme_minimal(base_size = 14) +
  labs(
    title = "Smoothed effect of SSB in Recruitment"
  )

# El EDF = 1 indica que la relación óptima es prácticamente lineal 
# El p-valor (0.085) y la deviance explicada (10%) sugieren que 
# aunque hay una tendencia positiva, la SSB no es el factor dominante 
# en el reclutamiento anual, predominando probablemente el ruido ambiental.

# Suavizado LOESS
ggplot(datos, aes(x = ssb, y = Recruits)) +
  geom_point() +
  geom_smooth(method = "loess", color = "blue") +
  theme_minimal()


ggpairs(datos[, c("ssb", "Recruits")])

##-- Autocorrelación de los reclutas
acf(datos$Recruits, main="Recruits ACF")
# No muestran autocorrelación significativa


##-- Outliers/influyentes

# Utilizamos la recta de regresión log-log
cooks.distance(lm2)
plot(lm2, which = 4)

hats <- hatvalues(lm2)
datos[hats > 0.12, ]  #2p/n

influence_summary <- influence.measures(lm2)
summary(influence_summary) 

library(car)
influencePlot(lm2, id=list(n=3))







