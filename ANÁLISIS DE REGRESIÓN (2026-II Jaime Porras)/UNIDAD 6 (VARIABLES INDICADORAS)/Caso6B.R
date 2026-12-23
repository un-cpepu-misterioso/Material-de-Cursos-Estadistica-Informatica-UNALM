library(dplyr)
orig = Caso6
final = Caso6 %>% filter(X8 == "Instagram")
final$X9 = factor(final$X9, levels = c("Micro", "Macro", "Mid"))
final$X9

modelo = lm(Y~X1+X2+X3+X4+X5+X6+X7+X9+X10, data = final)
modelo
summary(modelo)
anova(modelo)
modeloN = lm(Y~X1+X2+X3+X4+X5+X9, data = final)
modeloN
anova(modeloN,modelo)
#Cuando el nivel del creador del participante es Macro (1) con respecto al nivel Micro (0), las ventas diarias
#promedio (en dólares) aumentan aproximádamente en 11772.12 dólares.

#3)

c1= which(abs(rstandard(modeloN)) > 2)
c1
length(which(abs(rstandard(modeloN)) > 2) )

c2 = which(abs(rstudent(modeloN)) > 2)
c2
length(which(abs(rstudent(modeloN)) > 2))

intersect(c1,c2)
length(intersect(c1,c2))
