PD5$Experiencia = factor(PD5$Experiencia, levels = c("Principiante","Intermedio","Avanzado"))
PD5$Bicicleta = factor(PD5$Bicicleta, levels = c("Ruta", "Eléctrica", "Híbrida","Montaña"))
PD5$Sexo = factor(PD5$Sexo, levels = c("Masculino", "Femenino"))
PD5$Suplementos = factor(PD5$Suplementos, levels = c("Sí", "No"))

View(PD5)

modelo = lm(Velocidad ~., data = PD5)

#1)
modelohip = lm(Velocidad~. -IMC - Bicicleta - Suplementos, data = PD5)

anova(modelohip, modelo)
#P-Valor = 2.2*10^-16
#Se rechaza H0, por lo tanto, modelo es mejor que modelohip y la inclusión de una de las variables:
#IMC, Bicicleta y Suplementos, es significativa.

#2)
modelovar1 = lm(Velocidad~. -Experiencia, data = PD5)
anova(modelovar1, modelo) #EXPERIENCIA ES NO SIGNIFICATIVA

modelovar2 = lm(Velocidad ~. -Edad, data = PD5)
anova(modelovar2, modelo) #EDAD ES NO SIGNIFICATIVA

modelovar3 = lm(Velocidad ~. -Frecuencia, data = PD5)
anova(modelovar3, modelo) #FRECUENCIA ES SIGNIFICATIVA

modelovar4 = lm(Velocidad ~. -Tiempo, data = PD5)
anova(modelovar4, modelo) #TIEMPO ES SIGNIFICATIVA

modelovar5 = lm(Velocidad ~. -IMC, data = PD5)
anova(modelovar5, modelo) #IMC ES NO SIGNIFICATIVO

modelovar6 = lm(Velocidad ~. -Bicicleta, data = PD5)
anova(modelovar6, modelo) #BICICLETA ES SIGNIFICATIVA

modelovar7 = lm(Velocidad ~. -Sexo, data = PD5)
anova(modelovar7, modelo) #SEXO ES NO SIGNIFICATIVO

modelovar8 = lm(Velocidad~. -Suplementos, data = PD5)
anova(modelovar8, modelo) #SUPLEMENTOS ES SIGNIFICATIVA


modeloanidado = lm(Velocidad ~ Frecuencia + Tiempo + Bicicleta + Suplementos, data = PD5)
summary(modeloanidado)

#3)
library(olsrr)
res = ols_step_all_possible(modelo)
res
names(res$result)

#INFORMACIÓN BAYESIANA
which.min(res$result[,10])
res$result[93,]
modelosbic = lm(Velocidad ~ Frecuencia + Tiempo + Bicicleta + Suplementos, data = PD5)
ols_sbic(modelosbic, full_model = modelo)

#AMEMIYA
which.min(res$result[,14])
res$result[93,]
res$result[93,]$predictors
ols_apc(modelosbic)

#RMSE
which.min(res$result[,6])
res$result[255,]
res$result[255,]$predictors
modelormse = lm(Velocidad ~ Experiencia + Edad + Frecuencia + Tiempo + IMC + Bicicleta + Sexo + Suplementos, data = PD5)
#rmse = 2.0832

#CP DE MALLOWS
which.min(res$result[,8])
res$result[93,]
res$result[93,]$predictors
ols_mallows_cp(modelosbic, fullmodel = modelo)

#FPE
which.min(res$result[,13])
res$result[93,]$predictors
ols_fpe(modelosbic)


#4)
library(car)
modelo0 = lm(Velocidad ~ 1, data = PD5)
#Backward
step(modelo, direction = "backward", trace = FALSE)
modeloback = lm(Velocidad ~ Frecuencia + Tiempo + Bicicleta + Suplementos, data = PD5)

#Forward
step(modelo0, direction = "forward", scope = formula(Velocidad ~ Experiencia + Edad + Frecuencia + Tiempo + IMC + Bicicleta + Sexo + Suplementos))
modeloforward = lm(Velocidad ~ Tiempo + Bicicleta + Suplementos + Frecuencia, data = PD5)

#ANÁLISIS DE MÉTRICAS
summary(modeloback)$adj.r*100
summary(modeloback)$sigma
ols_pred_rsq(modeloback)*100

summary(modeloforward)$adj.r*100
summary(modeloforward)$sigma
ols_pred_rsq(modeloforward)*100

library(lmtest)
shapiro.test(modeloback$residuals)
bptest(modeloback)
dwtest(modeloback, alternative = "t")
