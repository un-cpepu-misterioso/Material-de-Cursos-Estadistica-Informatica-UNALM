library(olsrr)
#1)
#Exponencial
plot(log(PD3$Precio) ~ PD3$Criminalidad)
modeloexp = lm(log(PD3$Precio) ~ PD3$Criminalidad)
modeloexp
summary(modeloexp)$r.sq*100
ols_pred_rsq(modeloexp)*100

#Potencia
plot(log(PD3$Precio) ~log(PD3$Criminalidad))
modelopot = lm(log(PD3$Precio) ~log(PD3$Criminalidad))
modelopot
summary(modelopot)$r.sq*100
ols_pred_rsq(modelopot)*100

#Inversa de X
invX = 1/PD3$Criminalidad
plot(PD3$Precio ~ invX)
modeloinv = lm(PD3$Precio ~ invX)
modeloinv
summary(modeloinv)$r.sq*100
ols_pred_rsq(modeloinv)*100

#Logaritmo en X
plot(PD3$Precio ~ log(PD3$Criminalidad))
modelolog = lm(Precio ~ log(Criminalidad), data = PD3)
modelolog
summary(modelolog)$r.sq*100
ols_pred_rsq(modelolog)*100

nuevo = data.frame(Criminalidad = 75)
predict(modelolog, nuevo)

#2)
modelo = lm(Precio ~ Área+Habitaciones+Baños+Edad+Piso+Distancia+Criminalidad, data = PD3)
modelo
summary(modelo)

modeloN = lm(Precio ~ Área+Habitaciones+Baños+Distancia+Criminalidad, data = PD3)
modeloN
summary(modeloN)

#3)

#a)
#Raíz Cuadrada
raizY = sqrt(PD3$Precio)
modeloRaiz = lm(raizY ~ Área+Habitaciones+Baños+Distancia+Criminalidad, data = PD3)
modeloRaiz
summary(modeloRaiz)
ols_pred_rsq(modeloRaiz)*100

#Inverso
InvY = 1/PD3$Precio
modeloInvY = lm(InvY ~ Área+Habitaciones+Baños+Distancia+Criminalidad, data = PD3)
modeloInvY
summary(modeloInvY)
ols_pred_rsq(modeloInvY)*100

#Logaritmo
modeloLogY = lm(log(Precio) ~ Área+Habitaciones+Baños+Distancia+Criminalidad, data = PD3)
modeloLogY
summary(modeloLogY)
ols_pred_rsq(modeloLogY)*100

#Box-Cox
library(car)
Box = boxCox(modeloN, lambda = seq(-2,2, by = 0.1))
lambda = Box$x[which.max(Box$y)]
lambda
boxtransf = (PD3$Precio**lambda - 1)/lambda
modeloBox = lm(boxtransf ~ Área+Habitaciones+Baños+Distancia+Criminalidad, data = PD3)
modeloBox
summary(modeloBox)
ols_pred_rsq(modeloBox)*100


(predict(modeloBox, data.frame(Área = 100, Habitaciones = 5, Baños = 3, Distancia = 300, Criminalidad = 50))*lambda + 1)**(1/lambda)

#b)
shapiro.test(modeloRaiz$residuals)
bptest(modeloRaiz)
dwtest(modeloRaiz, alternative = "t")

shapiro.test(modeloInvY$residuals)
bptest(modeloInvY)
dwtest(modeloInvY, alternative = "t")

shapiro.test(modeloLogY$residuals)
bptest(modeloLogY)
dwtest(modeloLogY, alternative = "t")

shapiro.test(modeloBox$residuals)
bptest(modeloBox)
dwtest(modeloBox, alternative = "t")
