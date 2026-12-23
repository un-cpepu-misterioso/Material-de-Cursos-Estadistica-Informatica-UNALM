modelo = lm(VD~VI,data = datospractica)
modelo
anva = anova(modelo)
anva
##Prueba de normalidad (Anderson-Darling)
library(nortest)
ad.test(modelo$residuals)

#Prueba de homogeneidad (Barlett)
bartlett.test(residuals(modelo) ~ datospractica$VI)
