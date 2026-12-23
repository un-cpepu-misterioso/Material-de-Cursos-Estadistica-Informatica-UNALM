library(dplyr)
respuesta <- c(0.7, 1.10, 0.5,  # T1
               1.87, 1.99, 1.89,          # T2
               0.84, 0.65, 0.37)              # T3

tratamiento <- factor(c(rep("V1", 3), 
                        rep("V2", 3), 
                        rep("V3", 3)))
                      
Profundidad = factor(c("Int1","Int3","Int2","Int2","Int1","Int3","Int3","Int2","Int1"))

Densidad = factor(c("Den1","Den2","Den3"))

datos <- data.frame(tratamiento, respuesta,Profundidad,Densidad)

View(datos)

modelo = lm(respuesta ~ tratamiento+Profundidad+Densidad, data = datos)

Alpha = 0.05

mean(datos$respuesta)
#a)

#Y_(i)jk = 1.101111 + t_(i) + b_(j) + s_(k) + e_(i)jk

# - u = 1.101111: Efecto de la media general
# - Y_(i)jk: Valor observado del i-ésimo variedad de quinua, la j-ésima semilla de profundidad y el k-ésimo semilla
#            de densidad.
# - t_(i): Efecto de la i-ésima variedad de quinua
# - b_(j): Efecto de la j-ésima semilla de profundidad
# - s_(k): Efecto de la k-ésima semilla de densidad
# - e_(i)jk: Efecto del error experimental de la i-ésima variedad de quinua, la j-ésima semilla de profundidad y
#            la k-ésima semilla de densidad.
#b)
library(nortest)
library(lmtest)
ad.test(modelo$residuals)
bartlett.test(modelo$residuals ~ datos$tratamiento)
dwtest(modelo, alternative = "t")

#c)
anova(modelo)

GLE = anova(modelo)[4,1]

#d)
#PRUEBA DLS
library(agricolae)
anova <- aov(respuesta ~ tratamiento, data = datos)
compa <-LSD.test(anova,"tratamiento",group=FALSE,alpha=Alpha,console=TRUE) #Calcular (upr-lwr)/2 para obtener ALS(T)

CME <- compa$statistics$MSerror
t <- qt(1-Alpha/2,GLE)
DLS <- t*sqrt(CME*(1/3+1/3)) ##PONER DENOMINADORES CORRECTOS AL ESTADÍSTICO DE PRUEBA

abs(mean((datos %>% filter(tratamiento == "V3"))$respuesta) - mean((datos %>% filter(tratamiento == "V1"))$respuesta))
DLS #Estadístico de Prueba

#e)
#PRUEBA TUKEY
library(agricolae)
Prueba_tukey <- HSD.test(modelo,"tratamiento",group=T,console=T, alpha=Alpha)
modelotukey = aov(respuesta ~ tratamiento, data = datos)
TukeyHSD(modelotukey) #Calcular (upr-lwr)/2 para obtener ALS(T)

#f)
library(emmeans)
emm <- emmeans(modelo, ~ tratamiento)
emm
contrast <- contrast(emm, list("V1 vs V3" = c(1, 0, -1)),side = '>')
contrast
qt(1-Alpha, df = GLE)

#g)
library(emmeans)
emm <- emmeans(modelo, ~ tratamiento, level = 1-Alpha)
emm
contrast <- contrast(emm, list("V2 vs V1+V3" = c(-1, 2, -1)), side = '=')# aca van los coeficientes
contrast
qt(c(Alpha/2,1-Alpha/2), df = GLE)

#h)
####### Prueba de comparacion de Dunnett #######
library(DescTools)
DunnettTest(respuesta ~ tratamiento, data = datos, control = "V2",conf.level = 1-Alpha)
