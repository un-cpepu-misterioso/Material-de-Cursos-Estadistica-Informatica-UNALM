#Pregunta a)
cor.test(PD1$crecimiento,PD1$fertilizante,conf.level = 0.96)$conf

#Pregunta b)
r<-cor(PD1$crecimiento,PD1$fertilizante)
n<-nrow(PD1)
z<-(atanh(r)-atanh(0.8))*sqrt(n-3)
qnorm(0.04) #Cola izquierda
qnorm(0.04,lower.tail=F) #Cola derecha
qnorm(c(0.04/2,1-0.04/2)) #dos colas
pnorm(z)

#Pregunta c)
modelo<-lm(crecimiento~fertilizante,data=PD1)

#Pregunta d)
#Normalidad
shapiro.test(modelo$residuals)
#Homocedasticidad
library(lmtest)
bptest(modelo)
#Independencia
dwtest(modelo,alternative="t")

#Pregunta e)
anva<-anova(modelo)
CMRes<-anva[2,3]
LI<-(n-2)*CMRes/qchisq(1-0.04/2,n-2)
LS<-(n-2)*CMRes/qchisq(0.04/2,n-2)
c(LI,LS)

#Pregunta f)
b1<-modelo$coefficients[2]
eeb1<-summary(modelo)$coe[2,2]
tcal<-(b1-1.5)/eeb1
tcal
qt(0.04,n-2,lower.tail=F)
pt(tcal,n-2,lower.tail=F)

#Pregunta g)
summary(modelo)$r.sq*100

#Pregunta h)
modelo0<-lm(crecimiento~0+fertilizante,data=PD1)
anova(modelo0)
qf(0.04,1,39,lower.tail=F)
summary(modelo0)

#Pregunta i)
predict(modelo0, data.frame(fertilizante =5), 
        level = 0.96, interval = "prediction")
