#PROCEDIMIENTO DE LA REGRESIÓN LINEAL MÚLTIPLE
#1. Obtener gráficos descriptivos
#2. Estimación del modelo
#3. ANOVA (Prueba de hipótesis conjunta)
#4. Proceso de selección de variables (Prueba de Hipótesis individual e Intervalos de Confianza)
#5. Estimación del modelo final (luego de la selección de variables)
#6. Evaluación de supuestos (Normalidad de errores, Homocedasticidad, Independencia y Multicolinealidad)
## Si no se cumplen los supuestos se puede realizar: Transformación o detección de datos atípicos.
#7. Obtención de métricas (R**2, R**adj, sqrt(CME),etc)
#8. Realizar predicciones (Puntual o Intervalo)

#1. Análisis Descriptivo
pairs(Caso2,col="blue")

library(PerformanceAnalytics)
chart.Correlation(Caso2, histogram=TRUE)
library(GGally)
ggpairs(Caso2)
library(corrr)
corre = correlate(Caso2, method = "p", diagonal = 1)
corre %>% network_plot()
library(corrplot)
r = cor(Caso2)
corrplot(r, method = "ellipse")
corrplot(r, method = "number")

#2. Estimación del modelo
modelo1<-lm(tiempo~.,data=Caso2) ##Aa
modelo1<-lm(tiempo~Numero+Distancia,data=Caso2) #Bb
# Aa y Bb son códigos equivalentes
modelo1$residuals
y<-as.matrix(Caso2[,1])
x<-as.matrix(cbind(1,Caso2[,-1]))
solve(t(x)%*%x)%*%t(x)%*%y ##(X**t X)**-1 X**t y

#3. Análisis de Varianza
anova(modelo1) ##Útil para evaluar la significancia del modelo (PRUEBA DE HIPÓTESIS: H0: b1=b2=...=0)
#Se rechaza H0 en cada variable regresora, por lo que el modelo es significativo para ambas variables y no se saca ninguna
#Si una variable tenía P-VALOR > 0.05, debe sacarse al no tener significación o correlación con la variable respuesta.
#Esto es un proceso de selección de variables conjunta, más adelante debemos hacer la misma prueba pero para cada coeficiente
#individualmente.
summary(modelo1)
qf(0.05,2,22,lower.tail = F)

library(sasLM)
res = aov1(tiempo~.,Data=Caso2)
res
res[c(1,4,5),]

#4. Pruebas individuales
#H0: Bj = 0 (Xj debe sacarse del modelo)
#H1: Bj |=0 (Xj no debe sacarse del modelo)
#Estadístico: b^j/EE(b^j) tiene distribución t(n-k-1)
#n: Número de observaciones, k: número de regresoras
qt(c(0.05/2,1-0.05/2),22)

#4.1 Intervalos para los coeficientes
confint(modelo1,level = 0.95)
##Cada coeficiente debe poseer un intervalo que no contenga al cero para ser significativa.
##Se llega a la conclusión: Ambos coeficientes no contienen al cero, por lo que ambas son significativas, no se saca ninguna.


#5. Coeficiente de determinación y de detewerminación ajustado
#R2
summary(modelo1)$r.sq*100
#R2ajus
summary(modelo1)$adj.r*100

modelo2 = lm(tiempo~Numero, data = Caso2)
summary(modelo2)$r.sq*100
summary(modelo2)$adj.r*100

modelo3  = lm(tiempo ~ Distancia, data = Caso2)
summary(modelo3)$r.sq*100
summary(modelo3)$adj.r*100

#6. Predicciones
#puntual
predict(modelo1, data.frame(Numero = 8, Distancia = 30))

#Valor medio
predict(modelo1,data.frame(Numero=8,Distancia=30),level = 0.95,
        interval = "confidence")

#Valor individual
predict(modelo1,data.frame(Numero=8,Distancia=30),level = 0.95,
        interval = "predict")

#7. Multicolinealidad
##Es importante determinar si no existe correlación entre todas las variables regresoras para una buena estimación
library(car)
vif(modelo1) #-> Factor de Inflación de la varianza para la j-ésima variable regresora
#VIF = 1/(1-Rj**2), donde Rj es el coeficiente de determinación de un hipótetico modelo donde la j-ésima variable regresora
#se vuelve la variable respuesta y las variables regresoras restantes mantienen su rol.
#El VIF con esto, ve cada hipotético modelo con la correlación entre variables regresoras para determinar si hay relación.
#Por ello, se utiliza el coeficiente de determinación de cada hipotético modelo.
##Cuando VIF > 10, indica un problema grave de multicolinealidad, la j-ésima variable regresora posee mucha relación
##con el resto de variables regresoras debido a que posee un R grande y el VIF se dispara por ello (revisar fórmula).

