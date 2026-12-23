##VI: Temperatura (en C) del recinto
##VD: Ritmo cardiaco (en latidos/minuto) del lagarto
n = nrow(PD1)


##ANÁLISIS DE CORRELACIÓN
#a)
plot(x = PD1$X, y = PD1$Y, xlab = "Temperatura", ylab = "Ritmo Cardiaco", main = "Gráfico de dispersión")

#b)
r = cov(PD1$X,PD1$Y)/(sd(PD1$X)*sd(PD1$Y))
##r = 0.9621, Interpretación: El coeficiente de correlación de Pearson muestral indica que existe una fuerte relación lineal
##positiva entre la variación de temperatura del recinto y el ritmo cardiaco (latidos/minuto) del lagarto.

#c)
##H0: p = 0
##H1: p != 0
## alpha = 0.02
cor.test(PD1$Y, PD1$X, alternative = "t", method = "p", conf.level = 0.98)
## P-VALOR < alpha = 0.02
##Conclusión: Se rechaza H0 en favor a H1, indicando que la correlación entre la temperatura (en C) y el ritmo cardiaco
##del lagarto es significativa

#d)
cor.test(PD1$Y, PD1$X, conf.level = 0.98)$conf

#e)
##H0: p <= 0.6
##H1: p > 0.6
## alpha = 0.05
EstadZ = (atanh(r) - atanh(0.6))*sqrt(n - 3)
qnorm(1-0.05/2)
##Conclusión: Se rechaza H0 en favor a H1, indicando que la correlación poblacional entre la temperatura y el ritmo
##cardiaco es mayor a 0.6

##ANÁLISIS DE REGRESIÓN LINEAL SIMPLE
modelo = lm(Y~X,data = PD1)
modelo
anva = anova(modelo)
anva
SME = anva[2,2]
CME = anva[2,3]
SMReg = anva[1,2]
CMReg = anva[1,3]
SMT = SME + SMReg


#f)
b1 = cov(PD1$X,PD1$Y)/(sd(PD1$X)**2)
b0 = mean(PD1$Y) - b1*mean(PD1$X)
##Interpretación:
## - b0: Si la temperatura del recinto es igual a 0 grados centígrados, el ritmo cardiaco esperado del lagarto
##       será aproximádamente 1.459 latidos por minuto
## - b1: Al aumentar aproximadamente una unidad de temperatura en grados centígrados, el ritmo cardiaco del lagarto
##       aumentará en 0.9545 latidos por minuto aproximádamente.

#g)
##NORMALIDAD
hist(modelo$residuals)
##H0: Los errores se distribuyen normalmente
##H1: Los errores no se distribuyen normalmente
##alpha = 0.05
shapiro.test(modelo$residuals)
##P-VALOR 0.6058 > 0.05
##Conclusión: No existe evidencia estadística suficiente para afirmar que los errores no se distribuyen normalmente,
##por lo que no se rechaza H0 y los errores se distribuyen normalmente.

##HOMOGENEIDAD
library(lmtest)
##H0: Las varianzas son iguales
##H1: Las varianzas no son iguales
##alpha = 0.05
bptest(modelo)
##P-VALOR = 0.2973 > 0.05 = alpha
##Conclusión: No existe evidencia estadística suficiente para afirmar que las varianzas sean diferentes, por lo que
##no se rechaza H0 y las varianzas son iguales.

##INDEPENDENCIA
##H0: Los errores son independientes respecto a su media
##H1: Los errores no son independientes respecto a su media
dwtest(modelo)
##P-VALOR = 0.8722
##Conclusión: No existe evidencia estadística suficiente para afirmar que los errores no sean independientes, por lo que
##no se rechaza H0 y los errores son independientes respecto a su media.

#h)
##H0: b1 = 0
##H1: b1 != 0
##alpha = 0.05
anva
EstadF = CMReg/CME
qf(c(0.05/2, 1-0.05/2),1,18)
##Conclusión: Se rechaza H0 en favor a H1 indicando que la correlación del modelo es significativa.

#i)
confint(modelo, level = 0.98)
##Intervalo de confianza para b0: [0,5.8261]
##Intervalo de confianza para b1: [0.816,1.0931]

#j)
LI = (n-2)*CME/qchisq(1-0.02/2,n-2)
LS = (n-2)*CME/qchisq(0.02/2,n-2)
paste("Intervalo de confianza al 98% [",LI,";",LS,"]")

#k)
R = SMReg/SMT*100
summary(modelo)$r.sq*100
##El 94.50203% del ritmo cardiaco del lagarto resguardado el recinto es explicada por la temperatura que se le asigne.

#l)
predict(modelo,data.frame(X = 33),level = 0.98, interval = "confidence")
##Con una confianza del 98%, el intervalo que contiene el número medio de latidos del lagarto a una temperatura de 33C
##es [32.1166,33.8016].

#m)
predict(modelo, data.frame(X = 39), level = 0.98, interval = "predict")
##Con una confianza del 98%, el intervalo que contiene el número de latidos del lagarto a una temperatura de 39C
##es [34.8754,42.4973]
