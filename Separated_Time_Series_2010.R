# Análisis S-R separando los datos en reclutamientos altos/bajos
# por períodos de tiempo, antes y después de 2010.


library(ggplotFL)
library(tidyr)
library(dplyr)
library(ggplot2)
library(FLasher) 
library(mse)
library(LBSPR)
library(FLSRTMB)
library(FLBRP)
library(FLCore)
library(openxlsx)
library(ggrepel)

getwd()
setwd("C:/Users/Hele/Documents/TFM")
load("FLStock.RData")
summary(hom)

# 1. Periodo 1: 1992-2010
hom_p1 <- window(hom, end = 2010)

# 2. Periodo 2: 2010-2024
hom_p2 <- window(hom, start = 2010)


# Por completitud, aquí vemos si es coherente separar los datos en períodos
# es decir, si los datos de after son significativamente mayores de before
sum(rec(hom_p1) > median(rec(hom))) # 3
sum(rec(hom_p2) > median(rec(hom)))  # 13
# intuitivamente, hay más datos por encima de la mediana a partir de 2010

# Graficos
df_p1 <- as.data.frame(rec(hom_p1)) %>% mutate(periodo = "1992-2010")
df_p2 <- as.data.frame(rec(hom_p2)) %>% mutate(periodo = "2010-2024")
datos_boxplot <- rbind(df_p1, df_p2)

ggplot(datos_boxplot, aes(x = periodo, y = data, fill = periodo)) +
  geom_boxplot(alpha = 0.4, outlier.shape = NA) +
 
  geom_jitter(aes(color = periodo), width = 0.15, size = 2.5, alpha = 0.7) +
 
  scale_fill_manual(values = c("1992-2010" = "blue", "2010-2024" = "red")) +
  scale_color_manual(values = c("1992-2010" = "darkblue", "2010-2024" = "darkred")) +
 
  labs(
    title = "Recruitment Comparison Across Productivity Regimes",
    subtitle = "Periods 1992-2010 vs. 2010-2024",
    x = "Period",
    y = "Recruits",
    caption = "Note: The year 2010 is included in both series for transition analysis."
  ) +
  theme_minimal() +
  theme(legend.position = "none")

# vemos que los puntos en rojo (mayores o iguales a 2010) están casi todos por encima de 
# la mediana e incluso de los bigotes de la caja. lo contrario ocurre con las observaciones
# menores a 2010. a pesar de que el único outlier de todo el data frame es de antes de 2010
# el resto de observaciones se sitúan por debajo de la mediana

# test estadístico, contrastamos si la distribución de los datos de 2010 es mayor o menor
# que la de los años anteriores
# H0: P(recruits_after > recruits_before) <= 0.5 
# H1: P(recruits_after > recruits_before) > 0.5
wilcox.test(rec(hom_p2), rec(hom_p1), alternative = "greater", exact = FALSE)
# p-value: 0.0001887, rechazamos la hipótesis nula y aceptamos que los reclutamientos
# son mayores en a partir del año 2010




# Datos_before
sr_before <- FLSR(ssb = ssb(hom_p1), rec = rec(hom_p1))
plot(ssb(hom_p1))
plot(rec(hom_p1))

# Datos_after
sr_after <- FLSR(ssb = ssb(hom_p2), rec = rec(hom_p2))
plot(ssb(hom_p2))
plot(rec(hom_p2))


## Gráficas TFM

ssb_df <- rbind(
  as.data.frame(ssb(hom_p1)) %>% mutate(Period = "1992-2010"),
  as.data.frame(ssb(hom_p2)) %>% mutate(Period = "2010-2024")
)

rec_df <- rbind(
  as.data.frame(rec(hom_p1)) %>% mutate(Period = "1992-2010"),
  as.data.frame(rec(hom_p2)) %>% mutate(Period = "2010-2024")
)

ggplot(ssb_df, aes(x = year, y = data, color = Period, group = Period)) +
  geom_line(size = 1.2) +
  geom_point(size = 3) +
  scale_color_manual(values = c("1992-2010" = "steelblue", "2010-2024" = "firebrick")) +
  labs(title = "Spawning Stock Biomass (SSB) Trends",
       subtitle = "Comparison between productivity regimes",
       x = "Year", y = "SSB (t)", color = "Period") +
  theme_minimal(base_size = 14) +
  theme(legend.position = "bottom", panel.grid.minor = element_blank())

  ggplot(rec_df, aes(x = year, y = data, color = Period, group = Period)) +
    geom_line(size = 1.2) +
    geom_point(size = 3) +
    scale_color_manual(values = c("1992-2010" = "steelblue", "2010-2024" = "firebrick")) +
    labs(title = "Recruitment Trends",
         subtitle = "Comparison of recruitment levels by productivity regime",
         x = "Year", 
         y = "Recruits (10^3)", 
         color = "Period") +
    theme_minimal(base_size = 14) +
    theme(
      legend.position = "bottom", 
      panel.grid.minor = element_blank(),
      plot.title = element_text(face = "bold")
    )


### Modelos

# Modelo Beverton-Holt (before)
model(sr_before) <- bevholt()
sr_fit_before <- fmle(sr_before)
summary(sr_fit_before)
# Incluyendo 2010
# a=32935238; b=5098803 

params(sr_fit_before)
plot(sr_fit_before)
AIC(sr_fit_before)  # -27.03086
BIC(sr_fit_before)  # -25.14198



# Modelo Ricker (before)
model(sr_before) <- ricker()
sr_fit_before <- fmle(sr_before)
summary(sr_fit_before)
# a= 6.46; b= 1.24e-07

params(sr_fit_before)
plot(sr_fit_before)
AIC(sr_fit_before) #-27.03111
BIC(sr_fit_before) #-25.14223



# Modelo Segreg (before)
model(sr_before) <- segreg()
sr_fit_before <- fmle(sr_before)
summary(sr_fit_before)
# a=6.25; b=3.48e+05
params(sr_fit_before)
plot(sr_fit_before)
AIC(sr_fit_before)  # -27.21439
BIC(sr_fit_before)  # -25.32551

## Gráfica del modelo seleccionado (HS)
a_seg <- as.numeric(params(sr_fit_before)["a"])
b_seg <- as.numeric(params(sr_fit_before)["b"])

df_before <- data.frame(
  ssb_before = as.numeric(ssb(hom_p1)),
  rec_before = as.numeric(rec(hom_p1)),
  year_before = 1992:2010
)

ssb_seq <- seq(0, max(ssb_before) * 1.1, length.out = 500)
df_linea_seg <- data.frame(
  ssb = ssb_seq,
  rec = ifelse(ssb_seq <= b_seg, a_seg * ssb_seq, a_seg * b_seg)
)

ggplot(df_before, aes(x = ssb_before, y = rec_before)) +
  geom_line(data = df_linea_seg, aes(x = ssb, y = rec), color = "slateblue4", size = 1) +
  
  geom_point(color = "brown2", size = 2.5, alpha = 0.7) +
  geom_text_repel(aes(label = year_before), size = 3, color = "gray30") +
  
  scale_x_continuous(expand = expansion(mult = c(0, 0.05)), limits = c(0, NA)) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.05)), limits = c(0, NA)) +
  
  # Etiquetas y títulos
  labs(
    title = "S-R Relationship for the period 1992-2010",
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



# Es mejor el modelo Hockey-stick, ya que presenta un AIC y BIC ligeramente menor.
# Interpretación de los plots
# Curva ajustada: 
# Comportamiento lineal (pocos datos) de la curva ajustada hasta el punto de quiebre

# Year vs Residuals
# Patrón en forma de U, los residuos son algo más negativos en años medios y más 
# positivos en extremos. Variabilidad temporal en reclutamiento no explicada por SSB o
# factores ambientales.

# Residuos(t+1) vs Residuos(t)
# Pendiente prácticamente horizontal, no hay autocorrelación significativa, ruido
# independiente?

# Residuos vs SSB: 
# Linealidad

# Residuos vs Reclutas: 
# No hay heterocedasticidad significativa

# QQplot:
# Los residuos see ajustan bien a la línea, salvo pequeñas desviaciones en las colas
# Podemos aceptar normalidad



# Modelo Beverton-Holt (after)
model(sr_after) <- bevholt()
sr_fit_after <- fmle(sr_after)
summary(sr_fit_after)
# a=4550976; b=153135 
params(sr_fit_after)  
plot(sr_fit_after)
AIC(sr_fit_after) #-29.63133
BIC(sr_fit_after) # -28.21523



# Modelo Ricker (after)
model(sr_after) <- ricker()
sr_fit_after <- fmle(sr_after)
summary(sr_fit_after)
# a=1.76e-01; b=1.94e-06 
params(sr_fit_after)
plot(sr_fit_after)
AIC(sr_fit_after)  # -29.63748
BIC(sr_fit_after)  # -28.22138


# Modelo Segreg (after)
model(sr_after) <- segreg()
sr_fit_after <- fmle(sr_after)
summary(sr_fit_after)
# a=10.3; b=316715.2
params(sr_fit_after)
plot(sr_fit_after)
AIC(sr_fit_after)  # -29.79432
BIC(sr_fit_after)  # -28.37822

# Interpretación de los plots
# Curva ajustada:
# en todo el rango observado de datos, el reclutamiento es básicamente constante

# Year vs Residuals
# No se observa dependencia temporal,el modelo está capturando mejor la 
# dinámica actual sin sesgos temporales fuertes.

# Residuos(t+1) vs Residuos(t)
# No parece presentar autocorrelación temporal no muestra una pendiente clara 
# (la línea azul es casi horizontal), lo que sugiere que el reclutamiento de un 
# año no depende fuertemente del error del año anterior.

# Residuos vs SSB: 
# La gráfica indica que los residuos están simétricamente distribuidos en torno a 0.
# No hay indicios de heterocedasticidad.

# Residuos vs Reclutas: 
# No hay heterocedasticidad significativa

# QQplot:
# Los residuos se ajustan bien a la línea, salvo pequeñas desviaciones.
# Podemos aceptar normalidad

## Gráfica del modelo seleccionado (HS)
a_seg <- as.numeric(params(sr_fit_after)["a"])
b_seg <- as.numeric(params(sr_fit_after)["b"])

df_after <- data.frame(
  ssb_after = as.numeric(ssb(hom_p2)),
  rec_after = as.numeric(rec(hom_p2)),
  year_after = 2010:2024
)

ssb_seq <- seq(0, max(df_after$ssb_after) * 1.1, length.out = 500)
df_linea_seg <- data.frame(
  ssb = ssb_seq,
  rec = ifelse(ssb_seq <= b_seg, a_seg * ssb_seq, a_seg * b_seg)
)

ggplot(df_after, aes(x = ssb_after, y = rec_after)) +
  geom_line(data = df_linea_seg, aes(x = ssb, y = rec), color = "hotpink4", size = 1) +
  
  geom_point(color = "hotpink", size = 2.5, alpha = 0.7) +
  geom_text_repel(aes(label = year_after), size = 3, color = "gray30") +
  
  scale_x_continuous(expand = expansion(mult = c(0, 0.05)), limits = c(0, NA)) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.05)), limits = c(0, NA)) +
  
  # Etiquetas y títulos
  labs(
    title = "S-R Relationship for the period 2010-2024",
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


