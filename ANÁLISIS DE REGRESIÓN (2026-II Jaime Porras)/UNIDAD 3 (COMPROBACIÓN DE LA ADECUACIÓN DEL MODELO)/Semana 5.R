n = nrow(Caso3)
modelo1<-lm(mpg~.,data=Caso3)
modelo1
anva1 = anova(modelo1)
anva1 ##vol NO ES SIGNIFICATIVA
summary(modelo1) ##SE CORROBORA INDIVUDUALMENTE PARA CADA VARIABLE, efectivamente, vol SE VA
modelo2<-lm(mpg~sp+wt+hp,data=Caso3)
modelo2
anva2 = anova(modelo2)
anva2
summary(modelo2)

#Propiedades
resi<-modelo2$residuals
mean(resi)
CME<-summary(modelo2)$sigma^2 ##VARIANZA DE LOS ERRORES/CUADRADO MEDIO DEL ERROR, eleva al cuadrado 3.64

#1. Tipos de residuos
#a) Estandarizados
di1<-resi/sqrt(CME) ##SE CALCULA e_i/sqrt(CME) PARA EL RESIDUO ESTANDARIZADO
mean(di1)
sd(di1)

hii<-hatvalues(modelo2) ##SE CALCULA h_ii ES EL I-ÉSIMO ELEMENTO DE LA MATRIZ SOMBRERO 
sigma2 = summary(modelo2)$sigma^2
di2<-resi/sqrt(sigma2*(1-hii)) ##SE CALCULA e_i/sqrt(CME*(1-h_ii)) QUE ES EL RESIDUO ESTANDARIZADO

rstandard(modelo2) ##CALCULA LO MISMO, PERO COMO FUNCIÓN EN R

#b) Estudentizado
rstudent(modelo2) ##SE CALCULA e_i/sqrt(CME_i*(1-h_ii)) DONDE CME_i ES EL CUADRADO MEDIO DEL ERROR SIN EL I-ÉSIMO ERROR

#c) PRESS
PRESS = resi/(1-hii)
rstandard(modelo2, type="pred") ##CALCULA EL RESIDUAL PRESS

#2. Análisis de Residuales
#2.1 Normalidad
hist(resi) ##ANÁLISIS DESCRIPTIVO
qqnorm(resi)
boxplot(resi)
plot(density(resi))
library(vioplot)
vioplot(resi, horizontal = TRUE)##GRÁFICO DE VIOLÍN
plot(modelo2)


shapiro.test(resi) ##PRUEBA DE HIPÓTESIS
library(moments)
jarque.test(resi)
library(nortest)
ad.test(resi)
pearson.test(resi)
cvm.test(resi)
lillie.test(resi)
#Lillie te dice que los errores sí son normales, pero pearson, cvm y anderson darling te dicen
#que no son normales. Entonces, ¿qué decisión tomamos?, debemos hacerle caso a la mayoría. Entonces,
#los errores NO son normales.
library(PoweR)
statcompute(1,resi)

#Se crea un nuevo modelo
modelo21<-lm(mpg~sp+wt+hp,data=Caso3[-c(1,8),]) ##SE ELIMINAN LOS DATOS ATÍPICOS EN EL MODELO
hist(modelo21$residuals)
plot(modelo21)
shapiro.test(modelo21$residuals)

#2.2 Homogeneidad
plot(modelo2$fitted.values,resi) ##ANÁLISIS DESCRIPTIVO
plot(modelo2)

library(lmtest)
bptest(modelo2)
bptest(modelo21)
summary(modelo2)$sigma
summary(modelo21)$sigma

##EL SUPUESTO DE HOMOGENEIDAD NO SE CUMPLEN EN AMBOS MODELOS. CON ESTO SON 2 SUPUESTOS SIN CUMPLIR.

#2.3 Independencia
plot(1:82, resi) ## ANÁLISIS DESCRIPTIVO

dwtest(modelo2,alternative="t")
library(tseries)
runs.test(factor(resi>0)) ##EVALÚA CÓMO LOS ERRORES SE ACOMODAN POR RACHAS, MUCHAS RACHAS INDICAN
#QUE LOS ERRORES TIENEN UNA FORMA ESPECÍFICA DE ACOMODARSE, POR LO QUE NO SE PUEDE DECIR QUE SON
#INDEPENDIENTES.

#3. R2 Predicción
press = sum(rstandard(modelo2, type = "pred")^2)
(1-press/((n-1)*var(Caso3$mpg)))*100
##R**2 prediccion = 1-PRESS/SCT, donde PRESS es la suma de cuadrados de los errores PRESS
##Es otro coeficiente de determinación que se puede calcular en un modelo.
library(olsrr)
ols_pred_rsq(modelo2)*100##Cálcula el R**2 predicción
ols_pred_rsq(modelo1)*100
##El R**2 predicción mide qué tan bueno es nuestro modelo para predecir datos que no están en nuestra
##muestra.
##Un R**2 predicción bajo indica presencia de outliers que dificultan la predicción de datos en el modelo.



