#Práctica Dirigida 2

#a) Análisis descriptivo
pairs(PD2,col="red")
cor(PD2)

#b) Estimación del modelo
modelo1<-lm(Ventas~.,data=PD2)
modelo1

#c) Análisis de Varianza
anova(modelo1)
library(sasLM)
anva<-aov1(Ventas~.,Data=PD2) ##HIPÓTESIS CONJUNTA
anva[c(1,5,6),]
qf(0.04,3,96,lower.tail=F)
pf(513.5974,3,96,lower.tail=F)
summary(modelo1)

#d) Análisis individual de los coeficientes
summary(modelo1) ##HIPÓTESIS INDIVIDUAL
qt(c(0.04/2,1-0.04/2),96)
2*pt(1.926,96,lower.tail=F)

#e) Modelo reducido
modelo2<-lm(Ventas~Publicidad+Promociones,data=PD2)
modelo2

#f) Supuestos
#normalidad
shapiro.test(modelo2$residuals)
#homogeneidad
library(lmtest)
bptest(modelo2)
#independencia
dwtest(modelo2,alternative="t")

#g) Multicolinealidad
library(car)
vif(modelo2)

#h) Intervalo de confianza para los coeficientes
confint(modelo2,level = 0.96)

#i) Coeficiente de determinación
summary(modelo2)$r.sq*100
summary(modelo1)$r.sq*100

summary(modelo2)$adj.r*100
summary(modelo1)$adj.r*100

#j) Predicción para el valor individual
predict(modelo2,data.frame(Publicidad=12,Promociones=60), 
        level=0.96,interval="prediction")
