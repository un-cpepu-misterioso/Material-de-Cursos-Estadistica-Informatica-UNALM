
# =======================================================
# a) MODELO ADITIVO LINEAL Y SUS COMPONENTES
# =======================================================
# Modelo Matemático:
# Y_ij = mu + tau_i + beta_j + e_ij
#
# Donde:
# Y_ij   : Producción de papa de la i-ésima variedad en el j-ésimo tipo de suelo (en Tm/Ha).
# mu     : Media general de la producción de papa en Tm/Ha.
# tau_i  : Efecto fijo de la i-ésima Variedad de papa (i = 1, 2, ..., 8).
# beta_j : Efecto fijo del j-ésimo Tipo de Suelo / Bloque (j = I, II, III, IV).
# e_ij   : Error experimental aleatorio, e_ij ~ NII(0, sigma^2).


# =======================================================
# CREACIÓN DEL DATAFRAME CON LOS DATOS DE LA TABLA
# =======================================================
rendimiento <- c(09.2, 13.4, 11.0, 09.2,  # V1
                 21.1, 27.0, 26.4, 25.7,  # V2
                 22.6, 29.9, 24.2, 25.1,  # V3
                 15.4, 11.9, 10.1, 12.3,  # V4
                 12.7, 18.0, 18.2, 17.1,  # V5
                 20.0, 21.1, 20.0, 28.0,  # V6
                 23.1, 24.2, 26.4, 16.3,  # V7
                 18.0, 24.6, 24.0, 24.6) # V8

variedad <- factor(rep(c("V1", "V2", "V3", "V4", "V5", "V6", "V7", "V8"), each = 4))
suelo    <- factor(rep(c("I", "II", "III", "IV"), times = 8))

datos <- data.frame(variedad, suelo, rendimiento)


# =======================================================
# b) ANÁLISIS DE VARIANCIA (ANOVA) - alfa = 0.05
# =======================================================
# 1. Hipótesis:
# H0 : mu_1 = mu_2 = ... = mu_8 (No hay diferencia entre los rendimientos medios de las variedades)
# H1 : Al menos una variedad presenta un rendimiento medio diferente

# H0_b : beta_1 = beta_2 = beta_3 = beta_4 = 0 (Los tipos de suelo no afectan la producción)
# H1_b : Al menos un tipo de suelo presenta un efecto diferente en la producción

# 2. Ajuste del Modelo DBCA
modelo <- lm(rendimiento ~ variedad + suelo, data = datos)
anova_tabla <- anova(modelo)

cat("=======================================================\n")
cat("b) TABLA DE ANÁLISIS DE VARIANCIA (ANOVA)\n")
cat("=======================================================\n")
print(anova_tabla)

# Interpretación:
# p-valor (variedad) < 0.05 -> Se rechaza H0. Existe diferencia altamente significativa 
# entre los rendimientos medios de las variedades de papa.


# =======================================================
# c) PRUEBA DE HIPÓTESIS PLANIFICADA: V1 SUPERIOR A V2 EN 7 Tm/Ha
# =======================================================
# 1. Planteamiento de Hipótesis Unilateral:
# H0 : mu_V1 - mu_V2 <= 7  (V1 no es superior a V2 en más de 7 Tm/Ha)
# H1 : mu_V1 - mu_V2 > 7   (V1 es superior a V2 en más de 7 Tm/Ha)

# 2. Extracción de Parámetros
alfa <- 0.05
r <- 4                             # Número de repeticiones (Suelos)
CME <- anova_tabla$`Mean Sq`[3]    # Cuadrado Medio del Error
gl_error <- anova_tabla$Df[3]      # Grados de Libertad del Error (21)

media_V1 <- mean(datos$rendimiento[datos$variedad == "V1"])
media_V2 <- mean(datos$rendimiento[datos$variedad == "V2"])
dif_obs  <- media_V1 - media_V2

# 3. Estadística de Prueba (t)
EE_dif <- sqrt(2 * CME / r)        # Error Estándar de la diferencia de medias
t_calc_c <- (dif_obs - 7) / EE_dif
t_crit_c <- qt(1 - alfa, df = gl_error)
p_val_c  <- pt(t_calc_c, df = gl_error, lower.tail = FALSE)

cat("\n=======================================================\n")
cat("c) PRUEBA PLANIFICADA: H0: mu_V1 - mu_V2 <= 7\n")
cat("=======================================================\n")
cat("Media V1                  :", round(media_V1, 4), "\n")
cat("Media V2                  :", round(media_V2, 4), "\n")
cat("Diferencia Observada      :", round(dif_obs, 4), "\n")
cat("t Calculado               :", round(t_calc_c, 4), "\n")
cat("t Crítico (alfa = 0.05)   :", round(t_crit_c, 4), "\n")
cat("p-valor                   :", round(p_val_c, 4), "\n")

# Criterio de Decisión:
# p-valor = 1.0000 > 0.05 -> No se rechaza H0.
# Conclusión: No existe evidencia estadística para afirmar que la Variedad 1 sea superior
# a la Variedad 2 en 7 Tm/Ha (de hecho, V2 produce significativamente más que V1).


# =======================================================
# d) PRUEBA DE TUKEY: COMPARACIÓN ENTRE V3 Y V5 (alfa = 0.05)
# =======================================================
# 1. Hipótesis:
# H0 : mu_V3 = mu_V5  (No hay diferencia entre el rendimiento de V3 y V5)
# H1 : mu_V3 != mu_V5 (Hay diferencia significativa entre V3 y V5)

library(agricolae)

cat("\n=======================================================\n")
cat("d) PRUEBA DE TUKEY (agricolae)\n")
cat("=======================================================\n")
HSD.test(modelo, "variedad", group = TRUE, console = TRUE, alpha = 0.05)

# Cálculo del Amplitud Límite de Significancia ALS(t) o Valor Crítico (Vc)
k <- 8 # Número de tratamientos
q_tukey <- qtukey(p = 1 - alfa, nmeans = k, df = gl_error)
Vc_Tukey <- q_tukey * sqrt(CME / r)

media_V3 <- mean(datos$rendimiento[datos$variedad == "V3"])
media_V5 <- mean(datos$rendimiento[datos$variedad == "V5"])
dif_V3_V5 <- abs(media_V3 - media_V5)

cat("\n--- Evaluación Específica V3 vs V5 ---\n")
cat("Media V3                  :", round(media_V3, 4), "\n")
cat("Media V5                  :", round(media_V5, 4), "\n")
cat("Diferencia Absoluta |V3-V5|:", round(dif_V3_V5, 4), "\n")
cat("Valor Crítico (ALS Tukey) :", round(Vc_Tukey, 4), "\n")

# Criterio de Decisión:
# |V3 - V5| = 8.95 > ALS = 6.8262 -> Se rechaza H0.
# Conclusión: Existe diferencia estadísticamente significativa entre el rendimiento
# medio de la Variedad V3 (25.45 Tm/Ha) y la Variedad V5 (16.50 Tm/Ha).


# =======================================================
# e) CONTRASTE DE MEDIAS: V6 VS (V7 Y V8 JUNTAS) (alfa = 0.05)
# =======================================================
# 1. Hipótesis:
# H0 : mu_V6 - 0.5*(mu_V7 + mu_V8) = 0   <=>   2*mu_V6 - mu_V7 - mu_V8 = 0
# H1 : mu_V6 - 0.5*(mu_V7 + mu_V8) != 0  <=>   2*mu_V6 - mu_V7 - mu_V8 != 0

# Coeficientes del contraste en orden (V1, V2, V3, V4, V5, V6, V7, V8)
c_i <- c(0, 0, 0, 0, 0, 1, -0.5, -0.5)

# Cálculo de las medias de cada variedad
medias_var <- tapply(datos$rendimiento, datos$variedad, mean)

# Estimación del Contraste (L_hat)
L_hat <- sum(c_i * medias_var)

# Error Estándar del Contraste
EE_L <- sqrt(CME * sum((c_i^2) / r))

# Cálculo de la Estadística t y F
t_calc_e <- L_hat / EE_L
F_calc_e <- t_calc_e^2
p_val_e  <- 2 * (1 - pt(abs(t_calc_e), df = gl_error))

cat("\n=======================================================\n")
cat("e) CONTRASTE DE MEDIAS: V6 vs (V7 + V8)/2\n")
cat("=======================================================\n")
cat("Media V6                  :", round(medias_var["V6"], 4), "\n")
cat("Media Promedio (V7 y V8)  :", round((medias_var["V7"] + medias_var["V8"])/2, 4), "\n")
cat("Estimación del Contraste L:", round(L_hat, 4), "\n")
cat("Error Estándar EE(L)      :", round(EE_L, 4), "\n")
cat("F Calculado               :", round(F_calc_e, 4), "\n")
cat("p-valor                   :", round(p_val_e, 4), "\n")

# Criterio de Decisión:
# p-valor = 0.8366 > 0.05 -> No se rechaza H0.
# Conclusión: No existe diferencia estadísticamente significativa entre el rendimiento
# medio de la Variedad V6 y el rendimiento medio conjunto de las Variedades V7 y V8.