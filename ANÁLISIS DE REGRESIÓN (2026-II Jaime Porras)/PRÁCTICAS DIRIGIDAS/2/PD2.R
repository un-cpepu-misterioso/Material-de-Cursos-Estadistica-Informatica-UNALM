pairs(PD2)
cor(PD2)


##Estimación del modelo
modelobet = lm(Ventas~., data = PD2)
modelobet

library(sasLM)
anvabet = aov1(Ventas~., Data = PD2) ##ANOVA
anvabet
qf(1-0.04,3,96)
pf(513.5974,3,96,lower.tail = F) ##Prueba de hipótesis conjunta, hay al menos una variable significativa.

summary(modelobet)
qt(c(0.04/2,1-0.04/2),96)
2*pt(1.926,96,lower.tail = F)

##Modelo final
modelo = lm(Ventas~Publicidad+Promociones, data = PD2)
modelo

library(nortest)
library(lmtest)

hist(modelo$residuals)
shapiro.test(modelo$residuals)
ad.test(modelo$residuals)


bptest(modelo)

dwtest(modelo)

library(car)
vif(modelo)

confint(modelo, level = 0.96)

summary(modelo)$r.sq*100

predict(modelo, data.frame(Publicidad = 12, Promociones = 60), level = 0.96, interval = "predict")
