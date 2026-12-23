#ALGORITMO DE BOOTSTRAP DE OBSERVACIONES
#1. Tener tus datos X de la muestra extraída
#2. Extraer una muestra aleatoria con reemplazo de los datos X
#3. Calcular el modelo estimado con la muestra aleatoria con reemplazo obtenido
#4. Guardar los coeficientes estimados de ese modelo
#5. Repetir el paso 2 hasta el 4 hasta hacerlo B veces
#6. Luego de las B iteraciones, aplicar el promedio a todos los coeficientes estimados por variable predictora,
#   eso sería los coeficientes estimados, lo mismo aplicar la varianza para estimar el error estándar.

#Bootstrap de observaciones
boot1<-function(datos,B,y,conf){
  alfa = 1-conf
  datos<-as.matrix(datos)
  n<-nrow(datos)
  p<-ncol(datos)
  betas<-matrix(0,B,p) #SE CREA LA MATRIZ DE COEFICIENTES ESTIMADOS POR CADA MUESTRA CON REEMPLAZO QUE SE EXTRAIGA (MATRIZ DE CEROS CON B FILAS Y P COLUMNAS)
  for(i in 1:B){
    indices<-sample(1:n,n,T) #SE EXTRAE LA MUESTRA ALEATORIA CON REEMPLAZO
     betas[i,]<-lm(datos[indices,y]~datos[indices,-y])$coef #SE ESTIMA EL MODELO DE LA MUESTRA ESCOGIDA Y SE GUARDAN LOS COEFICIENTES
  }
  modelo<-apply(betas,2,mean) #SE APLICA LA MEDIA A TODOS LOS COEFICIENTES ESTIMADOS POR VARIABLE PREDICTORA
  eebetas<-apply(betas,2,sd) #SE APLICA LA DESVIACIÓN ESTÁNDAR A TODOS LOS COEFICIENTES ESTIMADOS POR VARIABLE PREDICTORA
  LI = apply(betas,2,quantile,alfa/2)
  LS = apply(betas,2,quantile,1-alfa/2)
  IC = cbind(LI,LS)
  return(list(betas = betas,modelo=modelo,ee=eebetas, IC = IC))
}

modelo<-lm(Y~.,data=Caso10)
summary(modelo)
modelo
set.seed(23)
resul = boot1(Caso10,B=100,1,0.95)
resul
confint(modelo, level = 0.95)

plot(density(resul$betas[,1])) #DENSIDAD DEL INTERCEPTO ESTIMADO
plot(density(resul$betas[,2])) #DENSIDAD DE LOS COEFICIENTES ESTIMADOS PARA LA VARIABLE PREDICTORA 1
plot(density(resul$betas[,3]))
plot(density(resul$betas[,4]))




#Bootstrap de residuos
boot2<-function(datos,B,y){
  datos<-as.matrix(datos)
  n<-nrow(datos)
  p<-ncol(datos)
  betas<-matrix(0,B,p) #AQUÍ SE GUARDARÁN LOS COEFICIENTES EN UNA MATRIZ DE B FILAS Y p COLUMNAS
  modelo<-lm(datos[,y]~datos[,-y]) #SE CREA EL MODELO CON TODOS LOS DATOS
  resi<-modelo$resi #SE GUARDAN LOS RESIDUOS
  esti<-modelo$fit #SE GUARDAN LOS FIT
  for(i in 1:B){
    betas[i,]<-lm(esti+sample(resi,n,T)~datos[,-y])$coef #SE ALEATORIZAN LOS FIT CON CUALQUIER RESIDUO (NO NECESARIAMENTE EL SUYO) Y SE CALCULA EL MODELO Y SU COEFICIENTE
  }
  betasboot<-apply(betas,2,mean) #SE GUARDAN LAS MEDIAS DE CADA VARIABLE PREDICTORA
  eebetasboot<-apply(betas,2,sd) #SE GUARDAN LAS DESVIACIONES ESTÁNDAR DE CADA VARIABLE ALEATORIA
  return(list(coefi=betasboot,ee=eebetasboot))
}

set.seed(20)
boot2(Caso10,500,1)
model<-lm(Y~.,data=Caso10)
model
summary(model)


#NOTAS:
#- Siempre verificar la multicolinealidad antes de aplicar el Bootstrap.
#- El Bootstrap de observaciones es menos sensible al incumplimiento de los supuestos que el
#  Bootstrap de los residuos.
#- El error estándar de los coeficientes en el Bootstrap suele ser mayor al error estándar real
#  del modelo.

#Validación Cruzada Clásica

#DATO CURIOSO: El AIC calculado de forma clásica siempre es menor que el AIC calculado en la VC.
#El problema que poseen las métricas de un modelo es que todas están evaluadas en un mismo conjunto de datos,
#lo que causa que el error se subestime y los valores sean muy optimistas. La VC es capaz de destapar el
#verdadero valor de las métricas.

modelo<-lm(Y~.,data=Caso10)
n<-nrow(Caso10)
APEcl = sum(modelo$res^2)/n #APE
APEcl


set.seed(23)
r<-5000 #NÚMERO DE ITERACIONES
APE<-c()
parte<-round(0.7*n)
for(i in 1:r){
indices<-sample(1:n,parte) #SE EXTRAE UNA MUESTRA ALEATORIA DE TAMAÑO parte
me<-Caso10[indices,] #MUESTRA DE ENTRENAMIENTO
mp<-Caso10[-indices,] #MUESTRA DE PRUEBA
modeloe<-lm(Y~.,data=me) #SE ENTRENA AL MODELO CON LOS DATOS DE ENTRENAMIENTO
yest<-predict(modeloe,data.frame(mp[,-1])) #SE EVALÚA EL MODELO EN LOS DATOS DE PRUEBA
resi<-mp$Y-yest #ERRORES OBTENIDOS DE LA PRUEBA
APE[i]<-sum(resi^2)/(n-parte) #SE CALCULA EL APE DE ESTA ITERACIÓN Y SE GUARDA
}
mean(APE)
APEcl

PRESS<-function(datos,y){ #LA MUESTRA DE PRUEBA ES DE 1 OBSERVACIÓN, SE ITERARÁN TODAS LAS OBSERVACIONES Y CADA UNO SERÁ LA MUESTRA DE PRUEBA
  datos<-as.matrix(datos)
  n<-nrow(datos)
  ei<-c()
  for(i in 1:n){
    modelopress<-lm(datos[-i,y]~datos[-i,-y]) #SE CREA EL MODELO SIN LA OBSERVACIÓN i
    estimado<-sum(modelopress$coef*c(1,datos[i,-y])) #SE ESTIMA EL FIT CON LA OBSERVACIÓN i
    ei[i]<-datos[i,y]-estimado #SE CALCULA EL ERROR DEL VALOR VERDADERO - ESTIMADO
  }
  pres<-sum(ei^2)/n #SE CALCULA EL PRESS DE TODOS LOS ERRORES OBTENIDOS
  return(pres)
}

PRESS(Caso10,1)



