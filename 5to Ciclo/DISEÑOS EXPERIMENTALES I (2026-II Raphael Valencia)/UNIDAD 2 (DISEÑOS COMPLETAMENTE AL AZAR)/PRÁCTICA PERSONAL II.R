modelo = lm(VD~VI, data =datospractica2)
modelo
anva = anova(modelo)
anva
hist(modelo$residuals)
library(nortest)
ad.test(modelo$residuals)
bartlett.test(modelo$residuals ~ datospractica2$VI)
