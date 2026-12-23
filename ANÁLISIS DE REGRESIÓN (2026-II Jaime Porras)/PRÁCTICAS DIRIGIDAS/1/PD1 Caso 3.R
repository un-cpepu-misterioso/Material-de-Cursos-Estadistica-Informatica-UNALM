#VI: Cantidad de fertilizante aplicado (en gramos)
#VD: Crecimiento de una planta de tomate (en centímetros)
n = nrow(PD1)

#ANÁLISIS DE CORRELACIÓN
#a)
r = cov(PD1$fertilizante,PD1$crecimiento)/(sd(PD1$fertilizante)*sd(PD1$crecimiento))
##H0: p = 0
##H1: p !=0
cor.test(PD1$crecimiento, PD1$fertilizante, alternative = "t", method = "p")
##P-VALOR < alpha = 0.05
##Conclusión: Se rechaza H0 en favor a H1, indicando que la correlación entre el fertilizante aplicado y el crecimiento
##de la planta de tomate es diferente de cero, por lo que hay relación lineal entre ellos.

#b)
##H0: p >= 0.8
##H1: p < 0.8
EstadZ = (atanh(r)-atanh(0.8))*sqrt(n-3)
qnorm(0.04)
##Conclusión: No existe evidencia estadística suficiente para determinar que la correlación sea menor a 0.8, por lo que
##no se rechaza H0.

#c)
cor.test(PD1$crecimiento, PD1$fertilizante, conf.level = 0.96)$conf
##Intervalo de confianza: [0.9433, 0.9850]

#ANÁLISIS DE REGRESIÓN SIMPLE

modelo = lm(crecimiento ~ fertilizante, data = PD1)
anva = anova(modelo)
anva
SME = anva[2,2]
CME = anva[2,3]
SMReg = anva[1,2]
CMReg = anva[1,3]
SMT = SME+SMReg

#d)
b1 = cov(PD1$fertilizante,PD1$crecimiento)/(sd(PD1$fertilizante)**2)
b0 = mean(PD1$crecimiento) - b1*mean(PD1$fertilizante)
##b1: Si no se aplica fertilizante se espera que la altura de la planta del tomate sea 11.05 centímetros
##b0: Por cada unidad de gramo de fertilizante que se echa a la planta de tomate esta crecerá en 1.46 centímetros aproximádamente

#e)
##H0: b1 = 0
##H1: b1 !=0
EstadF = CMReg/CME
qf(1-0.02,1,38)
##Conclusión: Se rechaza H0 en favor a H1 indicando que el modelo de regresión lineal simple es significativo

#f)
##NORMALIDAD
##H0: Los errores se distribuyen normalmente
##H1: Los errores no se distribuyen normalmente
##alpha = 0.05
hist(modelo$residuals)
shapiro.test(modelo$residuals)
##Conclusión: No existe evidencia estadística suficiente para determinar que los errores no se distribuyen normalmente,
##por lo que no se rechaza H0

##HOMOGENEIDAD
##H0: Las varianzas son homogéneas
##H1: Las varianzas no son homogéneas
##alpha = 0.05
library(lmtest)
bptest(modelo)
##Conclusión: No existe evidencia estadística suficiente para determinar que las varianzas no son homogéneas, por lo que
##no se rechaza H0

##INDEPENDENCIA
##H0: Los errores son independientes respecto a su media
##H1: Los errores no son independientes respecto a su media
dwtest(modelo)
##Conclusión: No existe evidencia estadística suficiente para determinar que los errores no son independientes respecto
##a su media, por lo que no se rechaza H0.

#g)
LI = sqrt((n-2)*CME/qchisq(1-0.02/2,n-2))
LS = sqrt((n-2)*CME/qchisq(0.02/2,n-2))
##Intervalo de confianza para la desviación estándar de los errores: [1.5427,2.6524]

#e)
R = SMReg/SMT*100
summary(modelo)$r.sq*100
##Interpretación: El 94.2338% de la variabilidad del crecimiento de la planta de tomate es explicado por la variabilidad
##de la cantidad de fertilizante que se le echa.

#f)
predict(modelo, data.frame(fertilizante = 10), conf.level = 0.98, interval = "predict")
predict(modelo, data.frame(fertilizante = 10), conf.level = 0.98, interval = "confidence")

##MODELO SIN INTERCEPTO
modelo0 = lm(crecimiento ~ 0+fertilizante, data = PD1)
anva0 = anova(modelo0)

#g)
##H0: b1 = 0
##H1: b1 !=0
CMReg0 = anva0[1,3]
CME0 = anva0[2,3]
EstadF0 = CMReg0/CME0
qf(1-0.02,1,39)
##Conclusión: Se rechaza H0 en favor a H1, indicando que el modelo es significativo

#h)
predict(modelo0, data.frame(fertilizante = 5), conf.level = 0.96, interval = "predict")
#Intervalo de confianza: [0.1129,23.3171]

confint(modelo, level = 0.96)
