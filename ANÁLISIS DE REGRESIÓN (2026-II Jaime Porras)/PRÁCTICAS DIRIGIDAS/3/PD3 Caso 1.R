library(mice)
data("mammalsleep") ##CONJUNTO DE DATOS
datos = mammalsleep ## Comodidad de nombre
head(datos, n = 8) ##Primeras n observaciones de la tabla
tail(datos, n = 7) ##Últimas n observaciones de la tabla
##Modelo de regresión lineal simple
##VI: Peso del cuerpo en kilogramos (bw)
##VD: Peso del cerebro en gramos (brw)
#a)
plot(brw ~ bw, data = datos, xlab = "Peso del cuerpo", ylab = "Peso del cerebro", main = "Gráfico de dispersión")

identify(x = datos$bw, y = datos$brw, labels = datos$species, plot = T, n = 3) ##Haciendo click en los puntos de datos
##podemos identificar qué especies de animales son esos puntos.

#b)
modelo = lm(brw ~ bw, data = datos)
modelo

##Grafica una línea recta lineal en el gráfico de puntos de los datos. Previamente debe haber un gráfico hecho con plot.
abline(modelo)

summary(modelo)$r.sq*100
summary(modelo)$sigma
library(olsrr)
ols_pred_rsq(modelo)*100
shapiro.test(modelo$residuals)
library(lmtest)
bptest(modelo)
library(nortest)
ad.test(modelo$residuals)
bartlett.test(modelo$residuals ~ datos$bw)
dwtest(modelo, alternative = "t")

#c)
#Transformación Ln(Y) vs Ln(X)
plot(log(brw) ~log(bw), data = datos) ##Los datos obtienen una relación lineal
modelotr = lm(log(brw) ~ log(bw), data = datos)
modelotr
abline(modelo, col = "red")
summary(modelotr)$r.sq*100
summary(modelotr)$sigma
ols_pred_rsq(modelotr)*100
shapiro.test(modelotr$residuals)
bptest(modelotr)
dwtest(modelotr, alternative = "t")

#d)
#Raíz cuadrada
plot(brw ~ sqrt(bw), data = datos) ##raíz cuadrada
modelosqrt = lm(brw ~ sqrt(bw), data = datos)
modelosqrt
summary(modelosqrt)$r.sq*100
summary(modelosqrt)$sigma
ols_pred_rsq(modelosqrt)*100
shapiro.test(modelosqrt$residuals)
bptest(modelosqrt)
dwtest(modelosqrt, alternative = "t")

#Raíz cubica
rcub = datos$bw**(1/3)
plot(rcub, datos$brw)
modelorcub = lm(datos$brw ~ rcub)
modelorcub
summary(modelorcub)$r.sq*100
summary(modelorcub)$sigma
ols_pred_rsq(modelorcub)*100
shapiro.test(modelorcub$residuals)
bptest(modelorcub)
dwtest(modelorcub, alternative = "t")

#Inversa (MODELO MALÍSIMO)
inv = 1/datos$bw
plot(inv, datos$brw)
modeloinv = lm(datos$brw ~ inv)
modeloinv
summary(modeloinv)$r.sq*100
summary(modeloinv)$sigma
ols_pred_rsq(modeloinv)*100
shapiro.test(modeloinv$residuals)
bptest(modeloinv)
dwtest(modeloinv, alternative = "t")

#Logaritmo natural de X
plot(brw ~ log(bw), data = datos)
modeloln = lm(brw ~ log(bw), data = datos)
modeloln
summary(modeloln)$r.sq*100
summary(modeloln)$sigma
ols_pred_rsq(modeloln)*100
shapiro.test(modeloln$residuals)
bptest(modeloln)
dwtest(modeloln, alternative = "t")

