##Haremos la transformación de Box-Cox
##VI: Altura (Height)
##VD: Diametro (Dbh)
library(alr4)
data("ufc")
datos = ufc

#a)
plot(Dbh ~ Height, data = datos)
modelo = lm(Dbh ~ Height, data = datos)
modelo
summary(modelo)$r.sq*100
summary(modelo)$sigma
ols_pred_rsq(modelo)*100
summary(modelo)$sigma^2*summary(modelo)$df[2]  ## Esto es SCE
shapiro.test(modelo$residuals)
bptest(modelo)
dwtest(modelo, alternative = "t")

#b) y c)
#Inversa
inv = 1/datos$Height
plot(datos$Dbh ~ inv)
modeloinv = lm(datos$Dbh ~ inv)
modeloinv
summary(modeloinv)$r.sq*100
summary(modeloinv)$sigma
ols_pred_rsq(modeloinv)*100
summary(modeloinv)$sigma^2*summary(modeloinv)$df[2]  ## Esto es SCE
shapiro.test(modeloinv$residuals)
bptest(modeloinv)
dwtest(modeloinv, alternative = "t")

#Raíz cuadrada
Heightsqrt = sqrt(datos$Height)
plot(datos$Dbh ~ Heightsqrt)
modelosqrt = lm(datos$Dbh ~ Heightsqrt)
modelosqrt
summary(modelosqrt)$r.sq*100
summary(modelosqrt)$sigma
ols_pred_rsq(modelosqrt)*100
summary(modelosqrt)$sigma^2*summary(modelosqrt)$df[2]  ## Esto es SCE
shapiro.test(modelosqrt$residuals)
bptest(modelosqrt)
dwtest(modelosqrt, alternative = "t")


#d)
library(car)
box = boxCox(modelo, lamda = seq(-2,2,by = 0.1)) #Gráfico que ve cómo es afecta el lambda en la transformación del modelo
lambda = box$x[which.max(box$y)] ##El mejor lambda para nuestro modelo
lambda ##Sale casi cero, por ende tenemos que usar la transformación ln(y)
modelo

#De todas formas, haremos el BoxCox con el lambda resultante para ver qué sale
yBox = (datos$Dbh^lambda - 1)/lambda
plot(yBox ~ datos$Height)
modeloBox = lm(yBox ~ datos$Height)
modeloBox
summary(modeloBox)$r.sq*100
summary(modeloBox)$sigma
ols_pred_rsq(modeloBox)*100
summary(modeloBox)$sigma^2*summary(modeloBox)$df[2] ## Esto es SCE
library(nortest)
shapiro.test(modeloBox$residuals)
ad.test(modeloBox$residuals)
bptest(modeloBox)
dwtest(modeloBox, alternative = "t")


#Transformación Ln(y)
PesoLn = log(datos$Dbh)
plot(PesoLn ~ datos$Height)
modeloLN = lm(PesoLn ~ datos$Height)
modeloLN
summary(modeloLN)$r.sq*100
summary(modeloLN)$sigma
ols_pred_rsq(modeloLN)*100
shapiro.test(modeloLN$residuals)
bptest(modeloLN)
dwtest(modeloLN, alternative = "t")
