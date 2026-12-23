plot(Caso4$Temperatura,Caso4$Viscocidad)
plot(Caso4$Viscocidad~Caso4$Temperatura)

library(lmtest)
#Modelo lineal simple
ml<-lm(Viscocidad~Temperatura,data=Caso4)
summary(ml)$r.sq*100
shapiro.test(ml$residuals)
bptest(ml)
dwtest(ml,alternative="t")

#modelo exponencial
me<-lm(Viscocidad~log(Temperatura),data=Caso4)
summary(me)$r.sq*100
shapiro.test(me$residuals)
bptest(me)
dwtest(me,alternative="t")

#Modelo potencia
mp<-lm(log(Viscocidad)~log(Temperatura),data=Caso4)
summary(mp)$r.sq*100
shapiro.test(mp$residuals)
bptest(mp)
dwtest(mp,alternative="t")

#Transformación de Box-Cox
library(car)
box<-boxCox(ml, lambda = seq(-2, 2, by = 0.1)) #USA EL MÉTODO DE LA MÁXIMA VEROSIMILITUD EN VEZ DE LA SUMA CUADRADA DE ERRORES
lambda<-box$x[which.max(box$y)]
yt<-(Caso4$Viscocidad^lambda-1)/lambda
mbc<-lm(yt~Temperatura,data=Caso4)
summary(mbc)$r.sq*100
shapiro.test(mbc$residuals)
bptest(mbc)
dwtest(mbc,alternative="t")
