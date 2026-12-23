##1)

#a)
#Modelo Potencia
plot(log(PD3$Horas), log(PD3$Consumo))
modelopot = lm(log(PD3$Consumo) ~ log(PD3$Horas))
modelopot
#y = 7.8879*x**0.471

#Modelo Exponencial
plot(PD3$Horas, log(PD3$Consumo))
modeloexp = lm(log(PD3$Consumo) ~ PD3$Horas)
modeloexp
#y = 127.142*e**0.00047x

##Recíproco

##Doble Recíproco

#b)
##Modelo Potencia
summary(modelopot)$r.sq*100
summary(modelopot)$sigma
library(olsrr)
ols_pred_rsq(modelopot)*100
shapiro.test(modelopot$residuals)
library(lmtest)
bptest(modelopot)
dwtest(modelopot, alternative = "t")

##Modelo Exponencial
summary(modeloexp)$r.sq*100
summary(modeloexp)$sigma
ols_pred_rsq(modeloexp)*100
shapiro.test(modeloexp$residuals)
bptest(modeloexp)
dwtest(modeloexp, alternative = "t")

#c)
##Modelo Potencia
ols_pred_rsq(modelopot)*100

##Modelo Exponencial
ols_pred_rsq(modeloexp)*100

exp(modelopot$coefficients[1])*1030^modelopot$coefficients[2]
predict(modelopot,data.frame(Horas = 1030))

##2)

#a)
modelo = lm(Consumo ~., data = PD3)
modelo
summary(modelo)
aov1(Consumo ~., Data = PD3)

modeloN = lm(Consumo ~ Voltaje + Corriente + Vibracion + Horas, data = PD3)
modeloN


#Raíz Cuadrada
modelosqrt = lm(sqrt(Consumo) ~. -Temp-Humedad, data = PD3)
modelosqrt
#Raíz Cúbica
modelocub = lm((Consumo)^(1/3) ~. -Temp-Humedad, data = PD3)
modelocub
#Logaritmo
modeloln = lm(log(Consumo) ~. -Temp-Humedad, data = PD3)
modeloln
#Box Cox
library(car)
box = boxCox(modelo, lambda = seq(-2,2, by = 0.1))
lambda = box$x[which.max(box$y)]
ybox = ((PD3$Consumo)^lambda - 1)/lambda
modelobox = lm(ybox ~ Voltaje + Corriente + Vibracion + Horas, data = PD3)
modelobox
summary(modelobox)

#b)
shapiro.test(modelosqrt$residuals)
bptest(modelosqrt)
dwtest(modelosqrt, alternative = "t")

shapiro.test(modelocub$residuals)
bptest(modelocub)
dwtest(modelocub, alternative = "t")

shapiro.test(modeloln$residuals)
bptest(modeloln)
dwtest(modeloln, alternative = "t")

shapiro.test(modelobox$residuals)
bptest(modelobox)
dwtest(modelobox, alternative = "t")

#c)
summary(modelosqrt)$sigma
summary(modelocub)$sigma
summary(modeloln)$sigma
summary(modelobox)$sigma

nuevo = data.frame(Voltaje = 200, Corriente = 15, Vibracion = 0.5, Horas = 1000)
(predict(modelobox, nuevo)*lambda + 1)**(1/lambda)
modelobox





