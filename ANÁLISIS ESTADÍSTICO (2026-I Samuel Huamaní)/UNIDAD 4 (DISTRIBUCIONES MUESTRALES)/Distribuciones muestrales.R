
# DISTRIBUCIÓN MUESTRAL DE LA MEDIA

# Con reemplazo
library(ggplot2)
library(gridExtra)
library(gtools)
library(gganimate)
# 1. Población finita de 10 elementos
poblacion <- 1:5
N <- length(poblacion)
n <- 2  # tamaño muestral

# 2. Generar todas las muestras posibles 
muestras <- expand.grid(rep(list(poblacion), n)) # Con reemplazo
muestras <- permutations(n = length(poblacion), r = n, v = poblacion) # Sin reemplazo
dim(muestras)
# 3. Calcular la media muestral para cada muestra
medias_muestrales <- rowMeans(muestras)

# 4. Calcular media y varianza poblacional
media_poblacional <- mean(poblacion)
var_poblacional <- var(poblacion) * (N - 1) / N  # varianza poblacional no muestral
var_teorica_media <- var_poblacional / n

# 5. Instalar librerías si no están



# 6. Crear data frames para graficar
df_poblacion <- data.frame(valor = poblacion)
df_medias <- data.frame(media = medias_muestrales)

# 7. Gráfico 1: Distribución de la población
g1 <- ggplot(df_poblacion, aes(x = valor)) +
  geom_bar(fill = "skyblue", color = "black", stat = "count", width = 0.8) +
  geom_vline(xintercept = media_poblacional, color = "red", linetype = "dashed", linewidth = 1) +
  labs(title = "Distribución de la población",
       subtitle = paste("Media =", media_poblacional),
       x = "Valor", y = "Frecuencia") +
  theme_minimal()

# 8. Gráfico 2: Distribución muestral de la media
g2 <- ggplot(df_medias, aes(x = media)) +
  geom_histogram(aes(y = ..density..), bins = 40, fill = "orange", color = "black") +
  geom_density(color = "darkred", size = 1) +
  geom_vline(xintercept = media_poblacional, color = "red", linetype = "dashed", linewidth = 1) +
  labs(title = "Distribución muestral de la media (n = 5)",
       subtitle = paste("Varianza teórica:", round(var_teorica_media, 4)),
       x = "Media muestral", y = "Densidad") +
  theme_minimal()

# 9. Mostrar gráficos lado a lado


grid.arrange(g1, g2, ncol = 2)


# TEOREMA CENTRAL DEL LIMITE

# 2. Generar la población asimétrica negativa (distribución beta)
set.seed(123)
N <- 100000
poblacion <- rbeta(N, shape1 = 5, shape2 = 2)  # asimetría negativa

# 3. Parámetros poblacionales
media_pob <- mean(poblacion)
var_pob <- var(poblacion)

# 4. Simular muchas muestras aleatorias y calcular medias muestrales
n <- 5           # tamaño de muestra
M <- 10000          # número de muestras
medias_muestrales <- replicate(M, mean(sample(poblacion, n)))

# 5. Crear dataframes
df1 <- data.frame(valor = poblacion)
df2 <- data.frame(media = medias_muestrales)

# 6. Gráfico: distribución de la población
g1 <- ggplot(df1, aes(x = valor)) +
  geom_histogram(bins = 40, fill = "skyblue", color = "black", aes(y = ..density..)) +
  geom_density(color = "blue", size = 1) +
  geom_vline(xintercept = media_pob, color = "red", linetype = "dashed") +
  labs(title = "Distribución de la población (asimétrica negativa)",
       subtitle = paste("Media =", round(media_pob, 4)),
       x = "Valor", y = "Densidad") +
  theme_minimal()

# 7. Gráfico: distribución muestral de la media
g2 <- ggplot(df2, aes(x = media)) +
  geom_histogram(bins = 40, fill = "orange", color = "black", aes(y = ..density..)) +
  geom_density(color = "darkred", size = 1) +
  geom_vline(xintercept = mean(medias_muestrales), color = "red", linetype = "dashed") +
  labs(title = "Distribución muestral de la media (n = 30)",
       subtitle = paste("Media muestral =", round(mean(medias_muestrales), 4)),
       x = "Media muestral", y = "Densidad") +
  theme_minimal()

# 8. Mostrar gráficos lado a lado
grid.arrange(g1, g2, ncol = 2)


#########################################################################




sqrt(23.3109^2/30+36^2/25)


(-3+10.26)/8.3638

mu_D_c <- 169.74 - 180
sigma_D_c <- sqrt(23.3109^2 / 30 + 36^2 / 25)

# P(D > -3)
p_c <- pnorm(-3, mean = mu_D_c, sd = sigma_D_c, lower.tail = FALSE)
p_c
