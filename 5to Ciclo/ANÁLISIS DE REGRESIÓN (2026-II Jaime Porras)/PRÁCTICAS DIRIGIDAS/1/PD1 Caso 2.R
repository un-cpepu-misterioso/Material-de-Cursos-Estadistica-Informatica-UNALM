##VI: Porcentaje de sacarosa por caña
##VD: Porcentaje de azucar por caña
n = nrow(PD1)
plot(x = PD1$X, y = PD1$Y)

##ANÁLISIS DE CORRELACIÓN

#a)
r = cov(PD1$X,PD1$Y)/(sd(PD1$X)*sd(PD1$Y))
##r=0.9853

#b)
##H0: p = 0
##H1: p != 0
##alpha = 0.03
cor.test(PD1$Y, PD1$X, alternative = "t", method = "p", conf.level = 0.97)
##P-VALOR < 0.03 = alpha
##Conclusión: Se rechaza H0 en favor a H1, indicando que la correlación poblacional es diferente de cero y es
##significativa.

#c)
##H0: p >=0.8
##H1: p < 0.8
##alpha = 0.03
EstadZ = (atanh(r)-atanh(0.8))*sqrt(n-3)
qnorm(0.03/2)
##Conclusión: No existe evidencia estadística suficiente para afirmar que la correlación poblacional es menor a 0.8
##por lo que no se rechaza H0 y la correlación poblacional es mayor o igual a 0.8

#d)
cor.test(PD1$Y, PD1$X, conf.level = 0.97)$conf

##ANÁLISIS DE REGRESIÓN LINEAL SIMPLE
modelo = lm(Y~X,data = PD1)
modelo
anva = anova(modelo)
anva
SME = anva[2,2]
CME = anva[2,3]
SMReg = anva[1,2]
CMReg = anva[1,3]
SMT = SMReg+SME

#e)
b1 = cov(PD1$X,PD1$Y)/(sd(PD1$X)**2)
b0 = mean(PD1$Y) - b1*mean(PD1$X)
#Interpretación:
#   - b0: Sin interpretación
#   - b1: Por cada unidad de porcentaje de sacarosa que se añade, el porcentaje de azucar en la caña aumenta aproximádamente
#         en un 0.8948%

#f)
##H0: b1 = 0
##H1: b1 !=0
##alpha = 0.03
EstadF = CMReg/CME
qf(c(0.03/2,1-0.03/2),1,7)
##Conclusión: Se rechaza H0 en favor a H1, indicando que el modelo es significativo.

##SUPUESTOS
##1) Normalidad de errores
##H0: Los errores se distribuyen normalmente
##H1: Los errores no se distribuyen normalmente
##alpha = 0.05
hist(modelo$residuals)
shapiro.test(modelo$residuals)
##P-VALOR > 0.05 = alpha
##Conclusión: No existe evidencia estadística suficiente para determinar que los errores no se distribuyen normalmente, por
##lo que no se rechaza H0 y los errores se distribuyen normalmente.


library(lmtest)
##2) Homogeneidad de varianzas
##H0: Las varianzas son iguales
##H1: Las varianzas no son iguales
##alpha = 0.05
bptest(modelo)
##P-VALOR = 0.8306 > 0.05 = alpha
##Conclusión: No existe evidencia estadística suficiente para determinar que las varianzas no sean iguales, por lo que
##no se rechaza H0 y las varianzas son iguales.


##3) Independencia de errores
##H0: Los errores son independientes respecto a su media.
##H1: Los errores no son independientes respecto a su media.
##alpha = 0.05
dwtest(modelo)
##P-VALOR = 0.943 > 0.05 = alpha
##Conclusión: No existe evidencia estadística suficiente para determinar que los errores no sean independientes, por lo que
##no se rechaza H0 y los errores son independientes.

#g)
confint(modelo, level = 0.97)

#h)
LI = (n - 2)*CME/qchisq(1-0.03/2,n - 2)
LS = (n - 2)*CME/qchisq(0.03/2,n - 2)
print("Intervalo de confianza: [0.0059,0.0721]")

#i)
R = SMReg/SMT*100
summary(modelo)$r.sq*100
##Interpretación: El 97.08% de la variabilidad del porcentaje de azucar en la caña es explicada por la variabilidad del
##porcentaje de sacarosa en esta misma

##j)
predict(modelo, data.frame(X = 12), level = 0.97, interval = "confidence")
