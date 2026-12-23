data(mtcars)
datos = mtcars[,-c(8,9)]
View(datos)
n = nrow(datos)
X = mtcars[,-c(1,8,9)]
r = round(cor(X),2) #SE CALCULA MATRIZ DE CORRELACIÓN
r
library(rstatix)
cor_mat(X,method="pearson") #FUNCIÓN ESPECIAL PARA CALCULAR LA MATRIZ DE CORRELACIÓN 




#ANÁLISIS DESCRIPTIVO
library(corrplot) ##PAQUETE QUE CALCULA GRÁFICAMENTE LA MATRIZ DE CORRELACIÓN CON UNA FIGURA (QUE INDICA LA MAGNITU DE CORRELACIÓN ENTRE 2 VARIABLES)
corrplot(corr = r)
corrplot(corr = r,method = "number")
corrplot(corr = r,method="ellipse")
library(psych)
R = cor(X) #SIN REDONDEO



##ANÁLISIS DE VER SI AL MENOS DOS VARIABLES ESTÁN INTERCORRELACIONADAS

#Criterio 1: KMO > 0.5 entonces las variables están intercorrelacionadas
KMO(r = R)$MSA

#Criterio 2: El absoluto del determinante de la matriz de correlación va de 0 a 0.5
det(R)

#Criterio 3: Prueba de Esfericidad de Bartlett
#H0: Las variables no están intercorrelacionadas
#H1: Las variables están intercorrelacionadas
cortest.bartlett(R = R,n = n)

#En los 3 criterios nos indican que las variables están intercorrelacionadas.




#CREACIÓN DEL MODELO
modelo = lm(mpg ~., data = datos)
diag(solve(R)) #SE CALCULA LA DIAGONAL DE LA INVERSA DE LA MATRIZ DE CORRELACIÓN (LOS VIF)
anova(modelo)
library(car)
vif(modelo)

step(modelo, direction = "backward")
modeloN = lm(mpg ~ hp + wt, data = datos)
vif(modeloN) #La selección de variables eliminó la multicolinealidad (esto no siempre sucede)

#Análisis con pvalores de las parejas de correlaciones
#H0: Las variables i y j no están correlacionadas
#H1: Las variables i y j sí están correlacionadas
cor_pmat(datos,method="pearson")




#ANÁLISIS DE COMPONENTES PRINCIPALES
library(FactoMineR)
com1 = PCA(X, scale.unit = T, ncp = 8) #TRANSFORMAMOS LOS DATOS PARA ELIMINAR LA CORRELACIÓN
punt = com1$ind$coord #GUARDAMOS LOS DATOS OBTENIDOS EN UNA VARIABLE
Rnew = cor(punt) #VEMOS SU MATRIZ DE CORRELACIÓN
Rnew
corrplot(corr = Rnew) #Se realizó con efectividad la eliminación de la multicolinealidad
datosnuevos = data.frame(mtcars$mpg, punt) #SE UNEN LOS NUEVOS DATOS TRANSFORMADOS A LA VARIABLE Y
View(datosnuevos)
modelonew = lm(mtcars.mpg~., data = datosnuevos)
summary(modelonew) #UN NUEVO MODELO LISTO PARA ANALIZAR CON DATOS SIN MULTICOLINEALIDAD, NOS QUEDAMOS SOLO CON EL COMPONENTE 1 POR SER SIGNIFICATIVO
vif(modelonew) #TODOS LOS VIF SALEN 1
com1$svd$V #COEFICIENTES DE LOS COMPONENTES
apply(X,2,mean)
apply(X,2,sd)




##ANÁLISIS DE EIGENSISTEMA
X = as.matrix(X)
V = t(X)%*%X
autov = eigen(V)$val
k = max(autov)/min(autov)
sqrt(k)
#Criterio:
#Si sqrt(k) <=10, no hay problemas de multicolinealidad
#Si 10 < sqrt(k) <= 31.62, hay problemas de multicolinealidad moderada
#Si sqrt(k) > 31.62, hay problemas graves de multicolinealidad

k_j = max(autov)/autov
sqrt(k_j)
#Criterio:
#Si sqrt(k_j) <=10, para todo j, no hay problemas de multicolinealidad
#Si 10 < sqrt(k_j) <= 31.62, para al menos un j, hay problemas de multicolinealidad moderada
#Si sqrt(k_j) > 31.62, para al menos un j, hay problemas graves de multicolinealidad



##------------------- CASO 8 -------------------
View(Caso8)
modelo = lm(precio ~., data = Caso8)
summary(modelo)

library(car)
vif(modelo)

library(corrplot)
X = Caso8[,c(2,3,4,5,6)]
r = cor(X)
r
corrplot(corr = r)
corrplot(corr = r, method = "number")
#MULTICOLINEALIDAD EN: Superficie - Area, Habitaciones - Area, Habitaciones - Superficie


##1er camino: Aplicando selección de variables y luego eliminar multicolinealidad
library(olsrr)
modelo0 = lm(precio ~ 1, data = Caso8)
step(modelo, direction = "backward", trace = F)
step(modelo0, direction = "forward", scope = formula(precio ~ 
                                                       Areat +Superficie + Habitaciones + 
                                                       Antigüedad + Distancia + Tipo 
                                                     + Zona + Estado), trace = F)
step(modelo0, direction = "both", scope = formula(precio ~ 
                                                       Areat +Superficie + Habitaciones + 
                                                       Antigüedad + Distancia + Tipo 
                                                     + Zona + Estado), trace = F)

modeloseleccionvar = lm(precio ~ Areat + Distancia + Antigüedad + Tipo + Zona + Estado, data = Caso8)
ols_aic(modeloseleccionvar)

vif(modeloseleccionvar)
Xselecvar = Caso8[,c(2,5,6)]
rselecvar = cor(Xselecvar)
corrplot(corr = rselecvar)
#LA SELECCIÓN DE VARIABLES ELIMINÓ LA MULTICOLINEALIDAD

#2do camino: Eliminar multicolinealidad y luego seleccionar variables
library(FactoMineR)
com1 = PCA(X, scale.unit = T, ncp = 5) #ncp = 5 debido a que tenemos 5 variables cuantitativas
punt = com1$ind$coord
com1$svd$V #COEFICIENTES DE LA COMBINACIÓN LINEAL (Revisar)
datosnuevos = data.frame(Caso8$precio, punt, Caso8$Tipo, Caso8$Zona, Caso8$Estado)
View(datosnuevos)
modelomultic = lm(Caso8.precio~., data = datosnuevos)
summary(modelomultic)

#Hacemos la selección de variables
modelo0multic = lm(Caso8.precio ~ 1, data = datosnuevos)
step(modelomultic, direction = "backward", trace = F)
step(modelomultic, direction = "forward", scope = formula(Caso8.precio ~ Dim.1 + Dim.2 + Dim.3 + Dim.4 + Dim.5 + Caso8.Tipo + Caso8.Zona + Caso8.Estado), trace = F)
step(modelomultic, direction = "both", scope = formula(Caso8.precio ~ Dim.1 + Dim.2 + Dim.3 + Dim.4 + Dim.5 + Caso8.Tipo + Caso8.Zona + Caso8.Estado), trace = F)

modeloselecmultic = lm(Caso8.precio ~ Dim.1 + Dim.3 + Dim.4 + Dim.5 + Caso8.Tipo + Caso8.Zona + Caso8.Estado, data = datosnuevos)
summary(modeloselecmultic)

#---Selección del modelo más adecuado---
ols_aic(modeloseleccionvar) #Mejor modelo
ols_aic(modeloselecmultic)

#Supuestos del modelo seleccionado
library(lmtest)
shapiro.test(modeloseleccionvar$residuals)
bptest(modeloseleccionvar)
dwtest(modeloseleccionvar, alternative = "t")
plot(modeloseleccionvar)
