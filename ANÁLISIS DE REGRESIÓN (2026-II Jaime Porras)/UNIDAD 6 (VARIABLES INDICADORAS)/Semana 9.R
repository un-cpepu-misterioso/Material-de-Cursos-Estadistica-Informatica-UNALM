#Ejemplo del ppt
data(mtcars)
autos<-mtcars[,c(1,6,8)] #CONJUNTO DE DATOS
str(autos)
View(autos)
autos$am<-factor(autos$vs, levels = c("1","0")) #SE TRANSFORMA LA VARIABLE CUALITATIVA A FACTOR Y LA CATEGORÍA DE
#REFERENCIA ES 1
str(autos)
library(ggplot2)
ggplot(data = autos) + aes(x = wt, y = mpg, color = vs) + geom_point() ##SE HACE UN GRÁFICO DE DISPERSIÓN DONDE SE
#VISUALIZA CÓMO SE COMPORTAN LOS DATOS CUANDO CAMBIA LA VARIABLE CUALITATIVA

modelo1 = lm(mpg ~ wt+vs, data = autos) #SE CREA EL MODELO
modelo1
summary(modelo1) #LA VARIABLE CUALITATIVA ES SIGNIFICATIVA, ES DECIR, QUE X_c SEA 1 SI INFLUYE EN CÓMO SE REGRESIONA
#EL MODELO


##------------------- CASO 6 -------------------
str(Caso6)
Caso6$sector<-factor(Caso6$sector) #SE CONVIERTE A FACTOR LA VARIABLE CUALITATIVA sector
Caso6$ubicacion<-factor(Caso6$ubicacion) #SE REALIZA LO MISMO CON Ubicación
Caso6$ubicacion<-factor(Caso6$ubicacion,levels=c("Europa","Asia-Pacifico","Norteamerica"))# SE ASIGNA LA CATEGORÍA
#REFERENCIA A Europa A LA VARIABLE CUALITATIVA Ubicación
str(Caso6)

modelo1<-lm(puntuacion~.,data=Caso6)
summary(modelo1)
anova(modelo1)

modelo2<-lm(puntuacion~empleados+RSE+CO2+renovable+sector+ubicacion,
            data=Caso6)
summary(modelo2)

shapiro.test(modelo2$residuals)
library(lmtest)
bptest(modelo2)
dwtest(modelo2,alternative="t")

plot(modelo2)

library(car)
vif(modelo2)


library(olsrr)
ols_pred_rsq(modelo2)*100
summary(modelo2)$sigma

nuevo = data.frame(empleados = 2000, RSE = 1500, CO2 = 20, renovable = 50, sector = "1", ubicacion = "Europa")
predict(modelo2, newdata = nuevo)


