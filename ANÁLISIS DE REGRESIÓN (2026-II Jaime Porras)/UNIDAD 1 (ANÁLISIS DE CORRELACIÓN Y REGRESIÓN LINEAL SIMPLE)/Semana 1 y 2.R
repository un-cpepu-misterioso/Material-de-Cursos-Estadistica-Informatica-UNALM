########################
#ANALISIS DE CORRELACION
########################

#1. Análisis Descriptivo
plot(Caso1$Precio,Caso1$Area,col="red",xlab="Precio",
     ylab="Area",main="Gráfico de Dispersión")

n<-nrow(Caso1)
num<-sum(Caso1$Precio*Caso1$Area)-n*mean(Caso1$Precio)*mean(Caso1$Area)
den<-sqrt((n-1)*var(Caso1$Precio)*(n-1)*var(Caso1$Area))
r<-num/den

cor(Caso1)
cor(Caso1$Precio,Caso1$Area)

  
#2. Análisis Inferencial
LI<-tanh((atanh(r)-(qnorm((1-0.05/2)))/sqrt(n-3)))
LS<-tanh((atanh(r)+(qnorm((1-0.05/2)))/sqrt(n-3)))
c(LI,LS)

r*sqrt(n-2)/sqrt(1-r^2)
qt(c(0.05/2,1-0.05/2),48)

cor.test(x = Caso1$Precio,y = Caso1$Area,alternative = "t",
         method = "p")

cor.test(x = Caso1$Precio,y = Caso1$Area,alternative = "g",
         method = "p")

#Prueba de Hipótesis para un valor hipotetico diferente de cero

z<-(atanh(r)-atanh(0.95))*sqrt(n-3)
z
qnorm(0.95)
qnorm(0.05,lower.tail=F)
1-pnorm(z)
pnorm(z,lower.tail = F)


cor_test_rho <- function(x, y, rho_h0, alternative = c("two.sided", "less", "greater")) {
  alternative <- match.arg(alternative)
  n <- length(x)
  r <- cor(x, y)
  z_obs <- atanh(r)
  z_h0 <- atanh(rho_h0)
  se <- 1 / sqrt(n - 3)
  z <- (z_obs - z_h0) / se
  if (alternative == "two.sided") {
    p_value<- ifelse(z>0,2*pnorm(z,lower.tail=F),2*pnorm(z))
  } else if (alternative == "less") {
    p_value <- pnorm(z)
  } else if (alternative == "greater") {
    p_value <- 1 - pnorm(z)
  }
  return(list(Zcal=z,pvalor=p_value))
}

cor_test_rho(x=Caso1$Precio, y=Caso1$Area, rho_h0=0.95, alternative = "greater") 
cor_test_rho(x=Caso1$Precio, y=Caso1$Area, rho_h0=0.9, alternative = "less") 
pnorm(5.82)

####################################
#ANALISIS DE REGRESION LINEAL SIMPLE
####################################
Caso1<-read.delim("clipboard")
#1. Diagrama de Dispersión
plot(Caso1$Area,Caso1$Precio,col="red",main="Gráfico de Dispersión")

#2. Estimación del modelo
n<-nrow(Caso1)
b1<-(sum(Caso1$Area*Caso1$Precio)-n*mean(Caso1$Area)*mean(Caso1$Precio))/((n-1)*var(Caso1$Area))
b0<-mean(Caso1$Precio)-b1*mean(Caso1$Area)  
modelo<-lm(Precio~Area,data=Caso1)

yes1<-modelo$coe[1]+modelo$coe[2]*Caso1[1,2]
res1<-Caso1[1,1]-yes1

modelo$fitted.values[1]
modelo$res[1]
#Propiedades
#a)
sum(modelo$residuals)
#b)
sum(Caso1$Precio)
sum(modelo$fitted.values)
#c)
sum(Caso1$Area*modelo$residuals)
#d)
sum(modelo$fitted.values*modelo$residuals)

#3. Supuestos
#3.1 Normalidad
hist(modelo$residuals)
shapiro.test(modelo$residuals)

#3.2 Homogeneidad
library(lmtest)
bptest(modelo)

#3.3 Independencia
dwtest(modelo,alternative = "t")

#4. Inferencia sobre la pendiente
#4.1 Prueba de hipótesis
anva<-anova(modelo)
anva
qf(0.05,1,48,lower.tail = F)
pf(1225.2,1,48,lower.tail = F)

res<-summary(modelo)
res
qt(c(0.05/2,1-0.05/2),n-2)

#4.2 Intervalo de confianza
LI<-res$coefficients[2,1]-qt(1-0.05/2,n-2)*res$coefficients[2,2]
LS<-res$coefficients[2,1]+qt(1-0.05/2,n-2)*res$coefficients[2,2]
c(LI,LS)
confint(modelo,level = 0.95)

#Intervalo de confianza para sigma2
CME<-anva[2,3]
LI<-(n-2)*CME/qchisq(1-0.05/2,n-2)
LS<-(n-2)*CME/qchisq(0.05/2,n-2)
c(LI,LS)
LS-LI
sqrt(c(LI,LS))

#5. Coeficiente de determinación
summary(modelo)$r.sq*100

#6. Estimación por intervalo para la respuesta media
#Para x0=100
sum(modelo$coefficients*c(1,100))
predict(modelo, data.frame(Area =100))
predict(modelo, data.frame(Area =100), level = 0.95,interval = "confidence")

#7. Estimación por intervalo para nuevas observaciones
predict(modelo, data.frame(Area =100), level = 0.95,interval = "prediction")

#8. Regresión por el origen
modelo0<-lm(Precio~0+Area,data=Caso1)
modelo0

#Supuestos
shapiro.test(modelo0$residuals)
library(lmtest)
dwtest(modelo0,alternative="t")

#Análisis de Varianza
anva0<-anova(modelo0)
qf(0.05,1,49,lower.tail=F)
summary(modelo0)
qt(c(0.05/2,1-0.05/2),49)
#R2
sum(modelo0$fitted.values^2)*100/sum(Caso1$Precio^2)
summary(modelo0)$r.sq*100

CME0<-anva0[2,3]
LI0<-(n-1)*CME0/qchisq(1-0.05/2,n-1)
LS0<-(n-1)*CME0/qchisq(0.05/2,n-1)
LS0-LI0
c(LI0,LS0)


#Predicción puntual
predict(modelo0, data.frame(Area =100))
#Valor medio
predict(modelo0, data.frame(Area =100), level = 0.95,interval = "confidence")
#Valor individual
predict(modelo0, data.frame(Area =100), level = 0.95,interval = "prediction")


#Ejemplo de Presión

#1. Análisis descriptivo
plot(Caso1$Peso,Caso1$`BP sistólica`,col="blue",main="Gráfico de Dispersión")
modelo<-lm(`BP sistólica`~Peso,data=Caso1)
abline(a = modelo$coefficients[1],b = modelo$coefficients[2])

hist(modelo$residuals)
boxplot(modelo$residuals)
shapiro.test(modelo$residuals)
library(lmtest)
bptest(modelo)
dwtest(modelo,alternative = "t")



