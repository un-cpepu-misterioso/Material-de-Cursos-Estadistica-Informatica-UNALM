# Pregunta b)
library(mvtnorm)

# medias
mu <- c(40, 60)

# matriz covarianza
Sigma <- matrix(c(4, 2,
                  2,10), nrow=2)

# Probabilidad:
# P(38<X<42 , Y<50)

# límite superior
upper <- c(42, 50)

# límite inferior
lower <- c(38, -Inf)

# cálculo
prob <- pmvnorm(
  lower = lower,
  upper = upper,
  mean = mu,
  sigma = Sigma
)

prob

# Pregunta c)


# Probabilidad:
# P(X>42 , Y>50)

# límite superior
upper <- c(Inf, Inf)

# límite inferior
lower <- c(42, 50)

# cálculo
prob <- pmvnorm(
  lower = lower,
  upper = upper,
  mean = mu,
  sigma = Sigma
)

prob