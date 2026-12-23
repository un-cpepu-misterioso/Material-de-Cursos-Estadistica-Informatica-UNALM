#Clase_1_DCA
#Ejemplo de aplicación_1 (desigual numero de repeticiones)
##### Modelo de DCA
modelo <- lm(peso~vitamina,data=datos)
modelo
##### Generando los residuales del modelo
em <-residuals(modelo)
em
##### Gráficos de los residuales
hist(em)
library(car)
qqPlot(em)

##### Prueba de normalidad de los errores del modelo
library(nortest)
##### Pueba Anderson-Darling 
ad.test(em)

#########################################################
###Resultados de la Prueba de Normalidad
#H0: Los errores se ajustan a una distribucion normal
#H1: Los errores NO se ajustan a una disitribucion normal
#Alfa= 0.05
#Prueba Estadistica: A = 0.25324
#Criterio de decision
#pvalor=0.7012 > alfa = 0.05 , no se rechaza Ho
#Conclusion: No se rechaza Ho, los errores se distribuyen 
#normalmente
#########################################################

##### Prueba de homocedasticidad de los errores del modelo
bartlett.test(em ~ datos$vitamina)

##########################################################
###Resultados de la prueba de Bartlett
#Ho:Los errores del modelo presentan homocedasticidad
#H1:Los errores del modelo no presentan homocedasticidad
#Alfa= 0.05
#Prueba Estadistica: Bartlett´s k-squared=0.60458
#Criterio de decision
#Utilizando palor
#pvalor=0.8954, no se rechaza Ho
#Los errores del modelo presentan homocedasticidad
##########################################################

##### Valor crítico
qchisq(0.05,3,lower.tail = F)

##########################################################
#Criterio de decision
#Utilizando valor critico
qchisq(0.95,3)
#Rpta: 7.814728
#conclusion: no se rechaza Ho
#Los errores del modelo presentan homocedasticidad
##########################################################

##### Cuadro ANOVA
anova(modelo)

##########################################################
##Resultados del cuadro de Anova
#Ho: U1=U2=U3=U4
#H1: Al menos un Ui es diferente a los demás
#Nivel de significación= 0.05
#Prueba Estadistica: F value = 8.8654
#Criterio de decision
#pvalor = 0.0007991 = 0.000000 < alfa se rechaza Ho
##########################################################

##### Valor crítico
qf(0.05,3,18,lower.tail = F)

##########################################################
#Valor critico
#qf(1-alfa, df factor,df residuals)
qf(0.95,3,18)
#Rpta: 2.975154
#Conclusion: se rechaza Ho, es decir al menos una de las 
#agencias es diferente a las demas al evaluar las ventas
#promedio
###########################################################


##### Valor crítico: región crítica
library(fastGraph)
shadeDist(qf(0.05,3,18,lower.tail = F),"df",3,26,lower.tail = F)

###### Pruebas de Comparación ######################################
###### Se aplica cuando se rechaza la hipotesis nula del ANOVA
##Resultados de la Prueba de Comparacion
#Letras iguales significa que no hay diferencia entre esos grupos
#Letras diferentes significa que si hay diferencia entre esos grupos
####################################################################
###### Prueba de Tukey ##########
####################################################################
library(agricolae)
HSD.test(modelo,"vitamina",group=T,console=T, alpha=0.05)
###### Prueba de Comparación Tukey
###### H0 : mui = muj  VS H1 : mui ≠ muj 
modelo2<-aov(peso ~ vitamina, data = datos)
TukeyHSD(modelo2)
#########################################################
####### Prueba de comparacion de Dunnett
#########################################################
library(DescTools)
DunnettTest(peso ~ vitamina, data = datos, control = "A")

########################################################
####### Prueba contrastes ortogonales
########################################################
library(emmeans)
# medias estimadas
emm <- emmeans(modelo, ~ vitamina)
emm
##### contraste A+B vs C+D
contrast <- contrast(emm, list("A+B vs C+D" = c(0.5, 0.5, -0.5, -0.5)))
contrast

# T_critico
qt(0.975, df = 18)   
qt(0.025, df = 18)   
# Se rechaza H0

##############################################################
####### Prueba de DLS
#############################################################
library(agricolae)
anova <- aov(peso ~ vitamina, data = datos)
LSD.test(anova,"vitamina",group=FALSE,alpha=0.05,console=TRUE)




library(agricolae)
datos_2raciones <- subset(datos, vitamina == c("A", "B"))

resultado_t <- t.test(peso ~ vitamina, data = datos_2raciones, var.equal = TRUE, conf.level = 0.999)
resultado_t


###############################################################
####### Prueba de T
###############################################################
library(emmeans)
# medias estimadas
emm <- emmeans(modelo, ~ vitamina)
emm
##### contraste A vs B
contrast <- contrast(emm, list("A vs B" = c(1, -1, 0, 0)))
contrast

contrast <- contrast(emm, list("A vs B" = c(1, -1, 0, 0)))
contrast

# T_critico
qt(0.975, df = 18)   
qt(0.025, df = 18)   
# Se rechaza H0




