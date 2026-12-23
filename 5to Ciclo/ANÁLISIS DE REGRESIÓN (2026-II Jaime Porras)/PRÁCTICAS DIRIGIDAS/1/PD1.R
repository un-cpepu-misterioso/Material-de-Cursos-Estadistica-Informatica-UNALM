# VI: Fertilizante
# VD: Crecimiento
n = nrow(PD1)

##a)
r=cov(PD1$crecimiento,PD1$fertilizante)/(sd(PD1$crecimiento)*sd(PD1$fertilizante))
LI = tanh(atan(r)-qnorm(1-0.04/2)/sqrt(n-3))
LS = tanh(atan(r)+qnorm(1-0.04/2)/sqrt(n-3))
print(paste0("Intervalo de confianza: [",as.character(LI),",",as.character(LS),"]"))

cor.test(PD1$crecimiento, PD1$fertilizante, conf.level = 0.96)$conf


#b)
## H0: p >= 0.8
## H  1 p < 0.8
## alpha = 0.04
Z = (atan(r)-atan(0.8))*sqrt(n - 3)
qnorm(0.04)
qnorm(0.04, lower.tail = F)
qnorm(c(0.04/2,1-0.04/2))
pnorm(Z,lower.tail = F) #P-VALOR
##Conclusión: No existe evidencia estadística suficiente para probar que la correlación entre la cantidad de fertilizante
## y el tamaño del tallo de la planta tenga una correlación inferior a 0.8.


##MODELO CON INTERCEPTO
modelo = lm(crecimiento ~ fertilizante, data = PD1)
anva = anova(modelo)

#c)
b1 = cov(PD1$crecimiento,PD1$fertilizante)/(sd(PD1$fertilizante)**2)
b0 = mean(PD1$crecimiento)-b1*mean(PD1$fertilizante)
modelo
##b0: No posee interpretación
##b1: Por cada unidad de fertilizante el tallo de la planta de tomate aumenta en 1.46cm su crecimiento.

#d)
##NORMALIDAD
hist(modelo$residuals)
shapiro.test(modelo$residuals)
## H0: Los errores se distribuyen normalmente.
## H1: Los errores no se distribuyen normalmente.
## P-VALOR = 0.2469 > alpha = 0.05
#Conclusión: No existe evidencia estadística suficiente para rechazar H0, por lo que los errores se distribuyen normalmente.

##HOMOGENEIDAD
## H0: Las varianzas son homogéneas.
## H1: Las varianzas no son homogéneas.
## alpha = 0.05
library(lmtest)
bptest(modelo)
#P-VALOR = 0.4513 > alpha = 0.05
##Conclusión: No existe evidencia estadística suficiente para rechazar H0, por lo que las varianzas son homogéneas.

##INDEPENDENCIA
## H0: Los errores son independientes respecto a su media
## H1: Los errores no son independientes respecto a su media.
## alpha = 0.05
dwtest(modelo)
##P-VALOR = 0.3535 > alpha = 0.05
#Conclusión: No existe evidencia estadística suficiente para rechazar H0, por lo que los errores son independientes.


#e)
CME = anva[2,3]
LIo = (n-2)*CME/qchisq(1-0.04/2,n-2)
LSo = (n-2)*CME/qchisq(0.04/2,n-2)
print(paste0("Intervalo de Confianza de la varianza al 96%: [",LIo,",",LSo,"]"))
##Interpretación: Con un nivel de confianza del 96%, la varianza de los errores se encuentra en el intervalo [2,511,6,526].


#f)
##H0: b1 <=1.5
##H1: b1 > 1.5
##alpha = 0.05
CME = anva[2,3]
VarX = sd(PD1$fertilizante)**2
Testad = (b1-1.5)/sqrt(CME/VarX)
summary(modelo)$coe[2,2]
qt(1-0.05/2,n-2)


#g)
summary(modelo)$r.sq*100
anva
SME = anva[2,2]
SMReg = anva[1,2]
SMT = SME + SMReg
R = SMReg/SMT
##Interpretación: El 94.234% de la variabilidad del crecimiento del tallo de la planta de tomate es explicado por la cantidad
##de fertilizante utilizado.

##MODELO SIN INTERCEPCIÓN
modelo0 = lm(crecimiento ~0+fertilizante, data = PD1)
modelo0
b1 = sum(PD1$crecimiento*PD1$fertilizante)/sum(PD1$fertilizante**2)
#h)
##H0: p = 0
##H1: p !=0
## alpha =0.04
testad = r*sqrt(n-2)/sqrt(1-r**2)
qt(c(0.04/2,1-0.04/2), df = n-2)
##i)
predict(modelo0, data.frame(fertilizante =5), level= 0.96, interval = "prediction")
##El intervalo que va de 0 a 23.902c, brinda un 96& de confianza de contener el tamaño del tallo de una planta
##a la que se aplicó 5gr. de fertilizante.
