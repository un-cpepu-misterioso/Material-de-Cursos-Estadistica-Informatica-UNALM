# Introduccion de datos
Dieta<-c(rep("A",6),rep("B",6),rep("C",5),rep("D",5))
RespA<-c(11.1,10.9,10.8,10.2,11.4,10.7)
RespB<-c(11.5,11,10.8,10.6,11.2,10.9)
RespC<-c(10.1,10.6,11.2,10.2,10.4)
RespD<-c(9.2,9.8,10.1,9.7,10.4)
RespGen<-c(RespA,RespB,RespC,RespD)

# Identificación de Factores
Dietaf<-as.factor(Dieta)

# Procedimiento para la Obtención de los resultados del modelo lineal 
Resp<-lm(RespGen~Dietaf)

# Resultados con el comando Summary
summary(Resp)

# ANOVA
aov(Resp)

#Residuales
res<-residuals(Resp)

# Prueba de Normalidad
shapiro.test(res)

library(nortest)
ad.test(res)

# Prueba de homogeneidad de Bartlett
bartlett.test(RespGen~Dietaf)

