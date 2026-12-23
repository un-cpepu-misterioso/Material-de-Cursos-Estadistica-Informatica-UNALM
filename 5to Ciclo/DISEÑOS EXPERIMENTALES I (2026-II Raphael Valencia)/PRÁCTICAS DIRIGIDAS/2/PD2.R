modelo = lm(Tiempo~Dieta, data = DatosPD2)
modelo
library(nortest)
ad.test(modelo$residuals) ##NORMALIDAD (POR PRUEBA DE HIPÓTESIS)
hist(modelo$residuals) ##NORMALIDAD (POR ANÁLISIS DESCRIPTIVO)
bartlett.test(modelo$residuals ~ DatosPD2$Dieta) ## HOMOGENEIDAD DE VARIANZAS
anva = anova(modelo)
anva ##ANOVA: IGUALDAD DE MEDIAS

