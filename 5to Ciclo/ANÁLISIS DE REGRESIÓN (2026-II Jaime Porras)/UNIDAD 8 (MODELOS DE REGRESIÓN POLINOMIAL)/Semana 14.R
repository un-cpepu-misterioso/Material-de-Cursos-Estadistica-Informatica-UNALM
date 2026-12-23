View(Caso9)
datos = Caso9
library(ggplot2)
ggplot(datos, aes(x=concentracion, y=resistencia)) + 
  geom_point() + theme_light()

#Modelo Lineal
mod1 <- lm(resistencia ~ concentracion, data=datos)
summary(mod1)
#Modelo Cuadrático
mod2 <- lm(resistencia ~ concentracion + I(concentracion^2), data=datos) #NUEVO MODELO Y ~ X + X^2
summary(mod2)
#Modelo Cúbico
mod4 = lm(resistencia ~ concentracion + I(concentracion^2) + I(concentracion^3), data = datos)
summary(mod4)

#Verificación de supuestos
shapiro.test(mod1$residuals)
shapiro.test(mod2$residuals)
shapiro.test(mod4$residuals)
library(lmtest)
bptest(mod1)
bptest(mod2)
bptest(mod4)

dwtest(mod1, alternative = "t")
dwtest(mod2, alternative = "t")
dwtest(mod4, alternative = "t")
library(car)
vif(mod2)
vif(mod4)

#Modelo sin el término lineal
mod3 <- lm(resistencia ~  I(concentracion^2), data=datos) #NUEVO MODELO Y ~ X^2 (sin el X)
summary(mod3)
shapiro.test(mod3$residuals)
bptest(mod3)
dwtest(mod3, alternative = "t")


ggplot(datos, aes(x=concentracion, y=resistencia)) + 
  geom_point() +
  geom_smooth(method='lm', formula=y~x, se=F, col='blue') +
  geom_smooth(method='lm', formula=y~x+I(x^2), se=F, col='red') +  
  geom_smooth(method='lm', formula=y~I(x^2), se=F, col='green') +
  geom_smooth(method='lm', formula=y~x+I(x^2)+I(x^3), se=F, col='purple')
   theme_light()

#Aplicación 1
options(scipen = 999)
library(ISLR)
data(Auto)
dim(Auto)
View(Auto)

Auto.data<-data.frame(Auto$horsepower,Auto$mpg) #SE CREA EL DATAFRAME CON UNA VARIABLE PREDICTORA
library(ggplot2)
library(dplyr)
ggplot() + aes(x = Auto$horsepower, y = Auto$mpg) + geom_point()

#Modelo de grado 1
Auto.m1 <- lm(Auto.mpg ~ Auto.horsepower, data = Auto.data)
summary(Auto.m1)
ggplot() + aes(x = Auto$horsepower, y = Auto$mpg) + geom_point() +
  stat_smooth(method = "lm", formula = y ~ x, color = "red")

#Modelo de grado 2
Auto.m2 <- lm(Auto.mpg ~ Auto.horsepower + I(Auto.horsepower^2), data = Auto.data)
summary(Auto.m2)

ggplot(Auto.data, aes(x = Auto.horsepower, y = Auto.mpg)) + geom_point() +
  stat_smooth(method = "lm", formula = y ~ x + I(x^2), color = "red")

shapiro.test(Auto.m2$residuals)
bptest(Auto.m2)

Auto.m4 <- lm(Auto.mpg ~  I(Auto.horsepower^2), data = Auto.data)
summary(Auto.m4)
ggplot(Auto.data, aes(x = Auto.horsepower, y = Auto.mpg)) + geom_point() +
  stat_smooth(method = "lm", formula = y ~  I(x^2), color = "red")


#Modelo de grado 3
Auto.m3 <- lm(Auto.mpg ~ Auto.horsepower + I(Auto.horsepower^2) + I(Auto.horsepower^3), data = Auto.data)
summary(Auto.m3)
ggplot(Auto.data, aes(x = Auto.horsepower, y = Auto.mpg)) + geom_point() +
  stat_smooth(method = "lm", formula = y ~ x + I(x^2) + I(x^3), color = "red")

#Modelo de grado 4
Auto.m4 <- lm(Auto.mpg ~ Auto.horsepower + I(Auto.horsepower^2) + I(Auto.horsepower^3)+I(Auto.horsepower^4), data = Auto.data)
summary(Auto.m4)
ggplot(Auto.data, aes(x = Auto.horsepower, y = Auto.mpg)) + geom_point() +
  stat_smooth(method = "lm", formula = y ~ x + I(x^2) + I(x^3)+ I(x^4), color = "red")


#Modelos polinomiales con mas de una variable predictora
library(alr4)
data(cakes)
head(cakes)
dim(cakes)
View(cakes)

par(mfrow=c(1,1))
plot(Y~X1,data=cakes)
plot(Y~X2,data=cakes)

X = as.matrix(cbind(1,cakes[,c(2,3)]))


#Modelo de regresión Lineal Múltiple
mod1<-lm(Y~X1+X2,data=cakes)
summary(mod1)

#Modelo de regresión polinomial de orden 2 sin interacción
mod2 <- lm(Y ~ X1 + X2 + I(X1^2) + I(X2^2), data = cakes)
summary(mod2)

#Modelo de regresión polinomial de orden 2 con interacción
mod3 <- lm(Y ~ X1 + X2 + I(X1^2) + I(X2^2)+X1*X2, data = cakes)
summary(mod3)

shapiro.test(mod3$residuals)
library(lmtest)
bptest(mod3)

#Modelo de regresión lineal con interacción sin términos lineales
mod4 <- lm(Y ~ X1 + X2 + X1*X2, data = cakes)
summary(mod4)
shapiro.test(mod4$residuals)
bptest(mod4)
