library(ggplot2)
library(tidyr)
library(dplyr)
library(FLCore)
library(ggplotFL)
library(FLasher) 
library(FLSRTMB)
library(gridExtra)
library(openxlsx)
library(FLa4a)
library(ggrepel)

getwd()
setwd("C:/Users/Hele/Documents/TFM")
load("FLStock.RData")

# Gráfico de capturas totales: 
df_catch <- as.data.frame(catch(hom))
ggplot(df_catch, aes(x = year, y = data)) +
  geom_line(color = "steelblue", size = 1) +
  geom_point(color = "steelblue") +
  theme_minimal() +
  labs(
    title = "Historical catch trends for the horse mackerel in Division 9.a",
    x = "Year",
    y = "Catch (t)"
  )

ssb_flq <- ssb(hom)
rec_flq <- rec(hom)

par(mfrow=c(1,2))
plot(ssb_flq)
plot(rec_flq) 


# Ajuste inicial
# Modelo de Beverton-Holt

sr <- FLSR(ssb = ssb_flq, rec = rec_flq)
model(sr) <- bevholt()
sr_fit_bh <- fmle(sr)
summary(sr_fit_bh)
params(sr_fit_bh)

# a=18737; b=2246116 

params_bh <- as.numeric(params(sr_fit_bh))
names(params_bh) <- names(params(sr_fit_bh))

# Representación gráfica
plot(sr_fit_bh)

## Interpretación: (izqda a derecha y de arriba abajo)
# Primera gráfica: pendiente creciente, casi lineal. muestra que con el aumento de
# SSB, aumentan los reclutas

# Segunda gráfica: Residuos (diferencia entre observados y predichos en escala
# logarítmica) vs Año.
# Parece haber una ligera tendencia positiva en los últimos años.

# Tercera gráfica: Autocorrelaciones de los residuos
# Se ve una autocorrelación ligeramente positiva - modelo AR(1)?

# Cuarta gráfica: Residuos vs. SSB
# No parece haber heterocedasticidad ya que están distribuidos aleatoriamente
# alrededor del 0

# Quinta gráfica: QQ-plot de los residuos: Aceptamos normalidad ya que no se desvían de la
# diagonal

# Sexta gráfica: Residuos vs reclutas
# No parece haber heterocedasticidad ya que están distribuidos aleatoriamente
# alrededor del 0


# Conclusión:
# El modelo se ajusta razonablemente bien a los datos. Los residuos son normales
# y homocedásticos, aunque muestran una ligera tendencia temporal y autocorrelación

# Gráfico

df <- data.frame(
  ssb = as.numeric(ssb_flq),
  rec = as.numeric(rec_flq),
  year = dimnames(ssb_flq)$year
)


a_bh <- as.numeric(params(sr_fit_bh)["a"])
b_bh <- as.numeric(params(sr_fit_bh)["b"])

ssb_seq <- seq(0, max(df$ssb) * 1.1, length.out = 200)
df_linea_bh <- data.frame(
  ssb = ssb_seq,
  rec = (a_bh * ssb_seq) / (b_bh + ssb_seq)
)


ggplot(df, aes(x = ssb, y = rec)) +
  # Línea del modelo Beverton-Holt
  geom_line(data = df_linea_bh, aes(x = ssb, y = rec), color = "firebrick", size = 1) +
  # Puntos de los datos
  geom_point(color = "navyblue", size = 2.5, alpha = 0.7) +
  
  geom_text_repel(aes(label = year), size = 3, color = "gray30") +
  
  scale_x_continuous(expand = expansion(mult = c(0, 0.05)), limits = c(0, NA)) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.05)), limits = c(0, NA)) +
  
  labs(
    title = "Stock-Recruitment Relationship",
    subtitle = "Beverton-Holt's model",
    x = "SSB (Spawning Stock Biomass)",
    y = "Recruitment",
    caption = paste0("Parameters: a = ", round(a_bh, 2), ", b = ", round(b_bh, 2))
  ) +
  theme_minimal() +
  theme(
    panel.grid.minor = element_blank(),
    plot.title = element_text(face = "bold", size = 14),
    axis.title = element_text(face = "bold")
  )


# Posibilidad de hacer un Beverton-Holt autorregresivo de orden 1?
model(sr) <- bevholtAR1()
sr_fit_bh_ar1 <- fmle(sr)
plot(sr_fit_bh_ar1)
summary(sr_fit_bh_ar1)
# a=4.56e+03; b=2.85e+05; rho=6.70e-01

# Gráfico
a_ar1   <- as.numeric(params(sr_fit_bh_ar1)["a"])
b_ar1   <- as.numeric(params(sr_fit_bh_ar1)["b"])
rho_ar1 <- as.numeric(params(sr_fit_bh_ar1)["rho"])

ssb_seq <- seq(0, max(df$ssb) * 1.1, length.out = 200)
df_linea_ar1 <- data.frame(
  ssb = ssb_seq,
  rec = (a_ar1 * ssb_seq) / (b_ar1 + ssb_seq)
)


ggplot(df, aes(x = ssb, y = rec)) +
  geom_line(data = df_linea_ar1, aes(x = ssb, y = rec), color = "darkorchid4", size = 1.2) +
  
  geom_point(color = "steelblue4", size = 2.5, alpha = 0.7) +
  
  geom_text_repel(aes(label = year), size = 3, color = "gray20") +
  
  scale_x_continuous(expand = expansion(mult = c(0, 0.05)), limits = c(0, NA)) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.05)), limits = c(0, NA)) +
  
  labs(
    title = "Stock-Recruitment Relationship",
    subtitle = "Beverton-Holt Model with AR(1)",
    x = "SSB (Spawning Stock Biomass)",
    y = "Recruitment",
    caption = paste0("Parameters: a = ", format(a_ar1, scientific = F, big.mark = ","), 
                     ", b = ", format(b_ar1, scientific = F, big.mark = ","), 
                     ", rho = ", round(rho_ar1, 3))
  ) +
  theme_minimal() +
  theme(
    panel.grid.minor = element_blank(),
    plot.title = element_text(face = "bold", size = 14),
    axis.title = element_text(face = "bold")
  )

# Gráfico comparativo de Beverton-Holt vs Beverton-Holt AR(1)
ggplot(df, aes(x = ssb, y = rec)) +
  geom_line(data = df_linea_bh, aes(x = ssb, y = rec), color = "firebrick", size = 1) +
  geom_line(data = df_linea_ar1, aes(x = ssb, y = rec), color = "darkorchid4", size = 1.2) +
  
  geom_point(color = "steelblue4", size = 2.5, alpha = 0.7) +
  
  geom_text_repel(aes(label = year), size = 3, color = "gray20") +
  
  scale_x_continuous(expand = expansion(mult = c(0, 0.05)), limits = c(0, NA)) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.05)), limits = c(0, NA)) +
  
  labs(
    title = "Beverton-Holt vs. Beverton-Holt AR(1): Model comparison",
    x = "SSB (Spawning Stock Biomass)",
    y = "Recruitment",
    caption = paste0("Parameters: a = ", format(a_ar1, scientific = F, big.mark = ","), 
                     ", b = ", format(b_ar1, scientific = F, big.mark = ","), 
                     ", rho = ", round(rho_ar1, 3))
  ) +
  theme_minimal() +
  theme(
    panel.grid.minor = element_blank(),
    plot.title = element_text(face = "bold", size = 14),
    axis.title = element_text(face = "bold")
  )


###- Modelo de Ricker

model(sr) <- ricker()
sr_fit_ricker <- fmle(sr)
plot(sr_fit_ricker)
params(sr_fit_ricker)
summary(sr_fit_ricker)

# Grafico
a_ricker <- as.numeric(params(sr_fit_ricker)["a"])
b_ricker <- as.numeric(params(sr_fit_ricker)["b"])

ssb_seq <- seq(0, max(df$ssb) * 1.1, length.out = 200)
df_linea_ricker<- data.frame(
  ssb = ssb_seq,
  rec = a_ricker * ssb_seq * exp(-b_ricker*ssb_seq)
)


ggplot(df, aes(x = ssb, y = rec)) +
  # Línea del modelo Ricker
  geom_line(data = df_linea_ricker, aes(x = ssb, y = rec), color = "salmon3", size = 1) +
  # Puntos de los datos
  geom_point(color = "green4", size = 2.5, alpha = 0.7) +
  
  geom_text_repel(aes(label = year), size = 3, color = "gray30") +
  
  scale_x_continuous(expand = expansion(mult = c(0, 0.05)), limits = c(0, NA)) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.05)), limits = c(0, NA)) +
  
  labs(
    title = "Stock-Recruitment Relationship",
    subtitle = "Ricker's model",
    x = "SSB (Spawning Stock Biomass)",
    y = "Recruitment",
    caption = paste0("Parameters: a = ", round(a_bh, 2), ", b = ", round(b_bh, 2))
  ) +
  theme_minimal() +
  theme(
    panel.grid.minor = element_blank(),
    plot.title = element_text(face = "bold", size = 14),
    axis.title = element_text(face = "bold")
  )



# Modelo Hockey Stick (Segmented Regression en FLSR)
model(sr) <- segreg()
sr_fit_seg <- fmle(sr)
summary(sr_fit_seg)
params(sr_fit_seg)
plot(sr_fit_seg)

# Gráfica
a_seg <- as.numeric(params(sr_fit_seg)["a"])
b_seg <- as.numeric(params(sr_fit_seg)["b"])

ssb_seq <- seq(0, max(df$ssb) * 1.1, length.out = 500)
df_linea_seg <- data.frame(
  ssb = ssb_seq,
  rec = ifelse(ssb_seq <= b_seg, a_seg * ssb_seq, a_seg * b_seg)
)

ggplot(df, aes(x = ssb, y = rec)) +
  geom_line(data = df_linea_seg, aes(x = ssb, y = rec), color = "royalblue4", size = 1) +
  
  geom_point(color = "darkorange2", size = 2.5, alpha = 0.7) +
  geom_text_repel(aes(label = year), size = 3, color = "gray30") +
  
  scale_x_continuous(expand = expansion(mult = c(0, 0.05)), limits = c(0, NA)) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.05)), limits = c(0, NA)) +
  
  # Etiquetas y títulos
  labs(
    title = "Stock-Recruitment Relationship",
    subtitle = "Segmented Regression Model (Hockey-stick)",
    x = "SSB (Spawning Stock Biomass)",
    y = "Recruitment",
    caption = paste0("Parameters: slope (a) = ", round(a_seg, 2), 
                     ", breakpoint (b) = ", format(b_seg, big.mark = ","))
  ) +
  theme_minimal() +
  theme(
    panel.grid.minor = element_blank(),
    plot.title = element_text(face = "bold", size = 14),
    axis.title = element_text(face = "bold")
  )



# Comparativa de los modelos
# Criterio AIC
print(paste0('Beverton-Holt: ',round(AIC(sr_fit_bh),4),' ',
             'Ricker: ',round(AIC(sr_fit_ricker),4), ' ',
             'Hockey Stick: ',round(AIC(sr_fit_seg),4), ' ',
             'Beverton-Holt AR(1): ',round(AIC(sr_fit_bh_ar1),4)))
# Criterio BIC
print(paste0('Beverton-Holt: ',round(BIC(sr_fit_bh),4),' ',
             'Ricker: ',round(BIC(sr_fit_ricker),4), ' ',
             'Hockey Stick: ',round(BIC(sr_fit_seg),4), ' ',
             'Beverton-Holt AR(1): ',round(BIC(sr_fit_bh_ar1),4)))

# En ambos criterios es mejor el BH AR(1)

par(mfrow=c(1,2))
profile(sr_fit_ricker, main="Ricker")
profile(sr_fit_bh, main="Beverton-Holt")



srs <- FLSRs(sapply(c('ricker', 'bevholt', 'bevholtAR1', 'segreg'), function(x) {
  y <- sr
  model(y) <- x
  return(fmle(y))}))
plot(srs)
plot(srs) + scale_color_discrete(name="SR models", breaks=c('ricker', 'bevholt', 'bevholtAR1', 'segreg'),
                                 labels=c("Ricker", "Beverton-Holt", "Beverton-Holt AR(1)", "Hockey-Stick"))

# argumento jitter (ggplot): facilita la visualización

p <- plot(srs)
p +
  geom_point(position = position_jitter(width = 0.1, height = 0.1)) +
  scale_color_discrete(
    name="SR models",
    breaks=c("ricker", "bevholt", "bevholtAR1", "segreg"),
    labels=c("Ricker", "Beverton-Holt", "Beverton-Holt AR(1)", "Hockey-Stick")
  )

# modelo de shepherd, lo hice por completitud pero no aporta mucho
model(sr) <- shepherd()
sr_fit_sh <- fmle(sr)
summary(sr_fit_sh)
params(sr_fit_sh)
plot(sr_fit_sh)
AIC(sr_fit_sh)





###########################################################################

# Comparamos los modelos de Beverton-Holt y Beverton-Holt AR(1) más en
# profundidad

# residuos
res_bh     <- as.numeric(residuals(sr_fit_bh))
res_bh_ar1 <- as.numeric(residuals(sr_fit_bh_ar1))

years <- datos$Year 
years <- years[-length(years)]

par(mfrow=c(3,2))

# series temporales
plot(years, res_bh, type="b", main="Residuos BH vs tiempo", ylab="resid", xlab="Year")
plot(years, res_bh_ar1, type="b", main="Residuos BH-AR1 vs tiempo", ylab="resid", xlab="Year")

# ACF
acf(res_bh, main="ACF residuos BH")
acf(na.omit(res_bh_ar1), main="ACF residuos BH-AR1")

# QQ-plot
qqnorm(res_bh); qqline(res_bh); title("QQ BH")
qqnorm(res_bh_ar1); qqline(res_bh_ar1); title("QQ BH-AR1")

# Box test (Ljung-Box) para autocorrelacion en residuos
Box.test(res_bh, type="Ljung-Box", lag = 5)      # lags (5,10)
Box.test(res_bh, type="Ljung-Box", lag = 10)

Box.test(res_bh_ar1, type="Ljung-Box", lag = 5)
Box.test(res_bh_ar1, type="Ljung-Box", lag = 10)

pacf(res_bh); pacf(na.omit(res_bh_ar1))

