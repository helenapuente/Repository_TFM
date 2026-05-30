library(ggplot2)

S_vec <- seq(0, 500, length.out = 1000)
# BEVERTON-HOLT
df_bh <- data.frame(S = S_vec, R = (20 * S_vec) / (1 + 0.05 * S_vec))

ggplot(df_bh, aes(x = S, y = R)) +
  geom_line(color = "aquamarine3", size = 1.2) +
  labs(title = "Stock-Recruitment Relationship: Beverton-Holt",
       x = "Spawning Stock Biomass (SSB)", y = "Recruitment (R)") +
  theme_minimal()

# RICKER
df_ri <- data.frame(S = S_vec, R = 5 * S_vec * exp(-0.005 * S_vec))
ggplot(df_ri, aes(x = S, y = R)) +
  geom_line(color = "brown3", size = 1.2) +
  labs(title = "Stock-Recruitment Relationship: Ricker",
       x = "Spawning Stock Biomass (SSB)", y = "Recruitment (R)") +
  theme_minimal()

# 3. CURVA HOCKEY-STICK 
S_blim <- 100
alpha <- 4
df_hs <- data.frame(S = S_vec, R = ifelse(S_vec < S_blim, alpha * S_vec, alpha * S_blim))

ggplot(df_hs, aes(x = S, y = R)) +
  geom_line(color = "darkolivegreen3", size = 1.2) +
  labs(title = "Stock-Recruitment Relationship: Hockey-Stick",
       x = "Spawning Stock Biomass (SSB)", y = "Recruitment (R)") +
  theme_minimal()
