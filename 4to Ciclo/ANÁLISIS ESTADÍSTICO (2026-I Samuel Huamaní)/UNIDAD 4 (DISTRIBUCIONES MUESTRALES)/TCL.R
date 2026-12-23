
# Teorema de limite central: 

# a) Población con distribución uniforme
set.seed(123)  # Para reproducibilidad
n_samples <- 1000  # Número de muestras
sample_sizes <- c(5, 10, 30,100,500)  # Tamaños de muestra

# Generar una población de 10000 valores de una distribución no normal (ej. uniforme)
poblacion <- runif(10000, min = 0, max = 10)

# Graficar la distribución de la población
par(mfrow = c(2, length(sample_sizes)))  # Dividir el área de gráficos
hist(poblacion, breaks = 30, probability = TRUE, col = "lightgreen", border = "green",
     main = "Distribución de la Población", xlab = "Valores de la Población")

# Añadir la curva de densidad de la población
lines(density(poblacion), col = "darkgreen", lwd = 2)

# Graficar las distribuciones de las medias muestrales para diferentes tamaños de muestra
for (n in sample_sizes) {
   sample_means <- replicate(n_samples, mean(sample(poblacion, n, replace = TRUE)))
   hist(sample_means, breaks = 30, probability = TRUE,
       main = paste("Medias muestrales, n =", n),
       xlab = "Medias muestrales",
       col = "lightblue", border = "blue")
  curve(dnorm(x, mean = mean(sample_means), sd = sd(sample_means)),
        col = "red", lwd = 2, add = TRUE)
}

# b) Población bimodal

set.seed(123)  # Para reproducibilidad
n_samples <- 1000  # Número de muestras
sample_sizes <- c(5, 10, 30, 100, 500)  # Tamaños de muestra

# Generar una población bimodal de 10000 valores: combinación de dos normales
poblacion <- c(rnorm(5000, mean = 2, sd = 1), rnorm(5000, mean = 8, sd = 1))

# Graficar la distribución de la población
par(mfrow = c(2, length(sample_sizes)))  # Dividir el área de gráficos
hist(poblacion, breaks = 30, probability = TRUE, col = "lightgreen", border = "green",
     main = "Distribución de la Población Bimodal", xlab = "Valores de la Población")

# Añadir la curva de densidad de la población
lines(density(poblacion), col = "darkgreen", lwd = 2)

# Graficar las distribuciones de las medias muestrales para diferentes tamaños de muestra
for (n in sample_sizes) {
  sample_means <- replicate(n_samples, mean(sample(poblacion, n, replace = TRUE)))
  
  # Graficar el histograma de las medias muestrales
  hist(sample_means, breaks = 30, probability = TRUE,
       main = paste("Medias muestrales, n =", n),
       xlab = "Medias muestrales",
       col = "lightblue", border = "blue")
  
  # Añadir la curva de la distribución normal teórica
  curve(dnorm(x, mean = mean(sample_means), sd = sd(sample_means)),
        col = "red", lwd = 2, add = TRUE)
}














