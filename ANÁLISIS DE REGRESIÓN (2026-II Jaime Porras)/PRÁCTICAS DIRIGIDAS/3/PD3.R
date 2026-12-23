#Caso 1
library(mice)
data("mammalsleep")
#head permite visualizar las n primeras observaciones
head(mammalsleep,n = 8)
#tail permite visualizar las n últimas observaciones
tail(mammalsleep,n = 7)

#a)
windows()
plot(brw~bw,xlab="Peso del cuerpo", ylab="Peso del cerebro",
     col="blue",main="Gráfico de dispersión",
     data=mammalsleep)
#identify permite identificar la etiqueta de n puntos en el gráfico
identify(x=mammalsleep$bw,y=mammalsleep$brw,
         labels=mammalsleep$species,plot=T,n=3)


#b) Modelo Lineal
ml<-lm(brw~bw,data=mammalsleep)
#abline permite trazar la ecuación de una recta
abline(ml,col="red")
summary(ml)$r.sq*100
summary(ml)$sigma
library(olsrr)
ols_pred_rsq(ml)*100
shapiro.test(ml$residuals)
library(lmtest)
bptest(ml)
dwtest(ml,alternative="t")


#c) Modelo Potencia
plot(log(brw)~log(bw),data=mammalsleep,col="blue")
mp<-lm(log(brw)~log(bw),data=mammalsleep)
abline(mp,col="red")
summary(mp)$r.sq*100
summary(mp)$sigma
ols_pred_rsq(mp)*100
shapiro.test(mp$residuals)
bptest(mp)
dwtest(mp,alternative="t")

#d)
#Transformación raíz cuadrada en X
plot(brw~sqrt(bw),data=mammalsleep,col="blue")
mrc<-lm(brw~sqrt(bw),data=mammalsleep)
abline(mrc,col="red")
summary(mrc)$r.sq*100
summary(mrc)$sigma
ols_pred_rsq(mrc)*100
shapiro.test(mrc$residuals)
bptest(mrc)
dwtest(mrc,alternative="t")

#Transformación raiz cúbica en X
xcu<-mammalsleep$bw^(1/3)
plot(brw~xcu,data=mammalsleep,col="blue")
mrcu<-lm(brw~xcu,data=mammalsleep)
summary(mrcu)$r.sq*100
summary(mrcu)$sigma
ols_pred_rsq(mrcu)*100
shapiro.test(mrcu$residuals)
bptest(mrcu)
dwtest(mrcu,alternative="t")

#Transformación inversa en x
xin<-1/mammalsleep$bw
mi<-lm(brw~xin,data=mammalsleep)
plot(brw~xin,data=mammalsleep,col="blue")
summary(mi)$r.sq*100
summary(mi)$sigma
ols_pred_rsq(mi)*100
shapiro.test(mi$residuals)
bptest(mi)
dwtest(mi,alternative="t")

mi2<-lm(brw~I(1/bw),data=mammalsleep)
bptest(mi2)
summary(mi2)$r.sq*100
summary(mi2)$sigma
ols_pred_rsq(mi2)*100
shapiro.test(mi2$residuals)
bptest(mi2)
dwtest(mi2,alternative="t")

#Caso 2
library(alr4)
data("ufc")
head(ufc)

#a)
plot(Dbh~Height,xlab="Altura del árbol", ylab="Diámetro del árbol",
     col="blue",main="Gráfico de dispersión",
     data=ufc)
ml<-lm(Dbh~Height,data=ufc)
abline(ml,col="red")

#b y c)
#Sin transformación
ml<-lm(Dbh~Height,data=ufc)
summary(ml)$r.sq*100
summary(ml)$sigma
ols_pred_rsq(ml)*100
shapiro.test(ml$residuals)
bptest(ml)
dwtest(ml,alternative="t")

#Transformación 1/x
mi<-lm(Dbh~I(1/Height),data=ufc)
summary(mi)$r.sq*100
summary(mi)$sigma
ols_pred_rsq(mi)*100
summary(mi)$sigma^2*summary(mi)$df[2]
shapiro.test(mi$residuals)
bptest(mi)
dwtest(mi,alternative="t")

#Transformación raiz cuadrada de x
mrc<-lm(Dbh~sqrt(Height),data=ufc)
summary(mrc)$r.sq*100
summary(mrc)$sigma
ols_pred_rsq(mrc)*100
summary(mrc)$sigma^2*summary(mrc)$df[2]
shapiro.test(mrc$residuals)
bptest(mrc)
dwtest(mrc,alternative="t")

#d) Box-Cox
library(car)
box<-boxCox(ml,lambda=seq(-2,2,by=0.1))
lambda<-box$x[which.max(box$y)]
lambda

ybc<-(ufc$Dbh^lambda-1)/lambda
mbc<-lm(ybc~Height,data=ufc)
summary(mbc)$r.sq*100
summary(mbc)$sigma
ols_pred_rsq(mbc)*100
summary(mbc)$sigma^2*summary(mbc)$df[2]
shapiro.test(mbc$residuals)
library(nortest)
ad.test(mbc$residuals)
bptest(mbc)
dwtest(mbc,alternative="t")

#Caso 3 (con mtcars)
datos<-mtcars[,-c(8,9)]
modelo1<-lm(mpg~.,data=datos)
summary(modelo1)

modelo2<-lm(mpg~disp+wt,data=datos)
shapiro.test(modelo2$residuals)
bptest(modelo2)

box<-boxCox(modelo2,lambda=seq(-2,2,by=0.1))
lambda<-box$x[which.max(box$y)]
lambda
ybc<-(datos$mpg^lambda-1)/lambda
modelo3<-lm(ybc~disp+wt,data=datos)
shapiro.test(modelo3$residuals)
bptest(modelo3)

plot(modelo3)
plot(modelo2)


#Caso 4
#Pregunta 1
#Modelo Exponencial
me<-lm(log(Precio)~Criminalidad,data=PD3)
summary(me)$r.sq*100
ols_pred_rsq(me)*100
exp(me$coefficients[1])

#Modelo Potencia
mp<-lm(log(Precio)~log(Criminalidad),data=PD3)
summary(mp)$r.sq*100
ols_pred_rsq(mp)*100
exp(mp$coefficients[1])

#Modelo con Trans 1/x
mi<-lm(Precio~I(1/Criminalidad),data=PD3)
summary(mi)$r.sq*100
ols_pred_rsq(mi)*100

#Modelo con Trans Lnx
mlx<-lm(Precio~log(Criminalidad),data=PD3)
summary(mlx)$r.sq*100
ols_pred_rsq(mlx)*100
mlx$coe[1]+mlx$coe[2]*log(75)
predict(mlx,data.frame(Criminalidad=75))

#Pregunta 2
modelo1<-lm(Precio~.,data=PD3)
summary(modelo1)
modelo2<-lm(Precio~Área+Habitaciones+Baños+Distancia+
              Criminalidad,data=PD3)
summary(modelo2)

#Pregunta 3