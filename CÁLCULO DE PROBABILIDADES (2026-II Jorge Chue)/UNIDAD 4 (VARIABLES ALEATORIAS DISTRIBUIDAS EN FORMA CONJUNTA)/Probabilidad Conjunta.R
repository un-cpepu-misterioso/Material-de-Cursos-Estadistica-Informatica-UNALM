# ====================================================
# CÁLCULO DE PROBABILIDADES
# DISTRIBUCIÓN NORMAL MULTIVARIADA
# ====================================================

# Cargar librería
library(mvtnorm)

# Vector de medias original
mu <- c(4, 12, 18)

# Matriz de varianzas-covarianzas original
Sigma <- matrix(c(3, 2, 2,
                  2, 6, 4,
                  2, 4, 9),
                nrow = 3, byrow = TRUE)
# Vector de medias
mean = mu[1:2]
mean

# Matriz de varianzas-covarianzas
sigma = Sigma[1:2, 1:2]
sigma

# ----------------------------------------------------
# 3. PROBABILIDAD CONJUNTA
# P(X1 < 5, X2 < 14)
# ----------------------------------------------------

p3 <- pmvnorm(
  lower = c(-Inf, -Inf),
  upper = c(5, 14),
  mean = mu[1:2],
  sigma = Sigma[1:2, 1:2]
)
p3 = as.numeric(p3)
p3

p4 <- pmvnorm(
  lower = c(3, 5),
  upper = c(4, 6),
  mean = mu[1:2],
  sigma = Sigma[1:2, 1:2]
)

p4 <- as.numeric(p4)
p4
# ----------------------------------------------------
# 4. PROBABILIDAD DENTRO DE UN ELIPSOIDE
# P(D^2 <= 7.814727903)
# D^2 ~ Chi-cuadrado(3)
# ----------------------------------------------------

p4 <- pchisq(7.814727903, df = 3)
p4
# ----------------------------------------------------
# MOSTRAR RESULTADOS
# ----------------------------------------------------

cat("Probabilidad marginal:", p1, "\n")
cat("Combinación lineal:", p2, "\n")
cat("Probabilidad conjunta:", p3, "\n")
cat("Región elipsoidal:", p4, "\n")



#######################################################################
###
###             Pruebas de bondad de ajuste
###
#######################################################################

library(MASS)
library(MVN)

set.seed(123)

mu <- c(4, 12, 18)

Sigma <- matrix(c(
  3, 2, 2,
  2, 6, 4,
  2, 4, 9
), nrow = 3, byrow = TRUE)

# Simular 100 observaciones
datos <- as.data.frame(
  mvrnorm(n = 100, mu = mu, Sigma = Sigma)
)

names(datos) <- c("X1", "X2", "X3")
View(datos)

# Prueba de Mardia
resultado_mardia <- mvn(
  data = datos,
  mvn_test = "mardia"
)
print(resultado_mardia)

# Prueba de Henze-Zirkler
resultado_hz <- mvn(
  data = datos,
  mvn_test = "hz"
)
print(resultado_hz)

# Prueba de Royston
resultado_royston <- mvn(
  data = datos,
  mvn_test = "royston"
)
print(resultado_royston)

# Prueba de Doornik-Hansen
resultado_dh <- mvn(
  data = datos,
  mvn_test = "doornik_hansen"
)
print(resultado_dh)