#1)
modelo = lm(Ventas ~., data = PD4)
summary(modelo)

library(lmtest)
shapiro.test(modelo$residuals)
bptest(modelo)
dwtest(modelo, alternative = "t")


#2)
#Leverange
hii = hatvalues(modelo)
p = sum(hii)
n = nrow(PD4)
c1 = which(abs(hii) > 2*p/n)
c1

#Residuos Estandarizados
c2 = which(abs(rstandard(modelo)) > 2)
c2

#Residuos Estudentizados
c3 = which(abs(rstudent(modelo)) > 2)
c3

#DFFITS
c4 = which(abs(dffits(modelo)) > 2*sqrt(p/n))
c4

#COVRATIO
covr = covratio(modelo)
c5 = which(covr > 1+3*p/n | covr < 1-3*p/n)
c5

#3)
comun = intersect(c1,c2)
comun
#Observaciones en común: 32 y 60
rstandard(modelo)[c(comun)]
#Se elimina el 60

modeloN = lm(Ventas ~., data = PD4[-60,])
shapiro.test(modeloN$residuals)
bptest(modeloN)
dwtest(modeloN, alternative = "t")

#4)
which.max(abs(rstudent(modelo)[c(c3)]))
modeloNEst = lm(Ventas ~., data = PD4[-13,])
shapiro.test(modeloNEst$residuals)
bptest(modeloNEst)
dwtest(modeloNEst, alternative = "t")

#5)
#La eliminación de observaciones en común de todos los criterios no siempre es la solución y hace que se cumplan los
#supuestos, solo siguiendo un criterio y eliminando una de sus observaciones se puede lllegar al mejor modelo.