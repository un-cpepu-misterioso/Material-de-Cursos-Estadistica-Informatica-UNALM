#Sin selección de variables

#1)
library(car)
modelo1 = lm(TAS~., data = PD6[,-9])
vif(modelo1) ##EXISTEN PROBLEMAS DE MULTICOLINEALIDAD

#2)
modelo2 = lm(TAS~. -LON, data = PD6[,-9])
vif(modelo2)

modelo3 = lm(TAS ~. -LON -NSV, data = PD6[,-9])
vif(modelo3) ##SE SOLUCIONÓ MULTICOLINEALIDAD

summary(modelo3)

modelo4 = lm(TAS~ NVD + PVT, data = PD6[,-9]) #SELECCIONAMOS VARIABLES SIGNIFICATIVAS
summary(modelo4)

#Con selección de variables
#3)
library(olsrr)
step(modelo1, direction = "backward", trace = F)
ols_step_backward_aic(modelo1)

modelobackw = lm(TAS ~ LON + NVD + PVT, data = PD6[,-9])
vif(modelobackw)

#4)
modelosinlon = lm(TAS ~NVD + PVT, data = PD6[,-9])
vif(modelosinlon)

#Con el método de Componentes Principales (ACP)
#5)
library(FactoMineR)
com1 = PCA(PD6[,-c(1,9)], scale.unit = T, ncp = 7)
punt = com1$ind$coord
punt
datosnuevos = data.frame(PD6[,1],punt)
View(datosnuevos)
modeloPCA = lm(TAS ~., data = datosnuevos)
vif(modeloPCA)

#6)
summary(modeloPCA)
ols_step_backward_aic(modeloPCA)

#Modelos Polinomiales
#7)
modelosinlon
summary(modelosinlon)$sigma^2 #0.0192

#a)
modelocuad = lm(TAS ~ NVD + PVT + I(NVD^2)+I(PVT^2), data = PD6[,-9])
modelocuad
summary(modelocuad)$sigma^2 #0.0146

#b)
modelodob = lm(TAS ~ NVD + PVT + NVD:PVT, data = PD6[,-9])
modelodob
summary(modelodob)$sigma^2 #0.0198

#c)
modelodobcuad = lm(TAS ~ NVD + PVT + NVD:PVT + I(NVD^2) + I(PVT^2), data = PD6[,-9])
modelodobcuad
summary(modelodobcuad)$sigma^2 #0.0150

#Con Bootstrap
#8)
set.seed(50)

#a)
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

res1 = boot1(PD6[,c(1,3,4)], B = 1000, y = 1, conf = 0.99) #SE EJECUTA EL BOOTSTRAP
coefi = as.matrix(res1$modelo) #SE OBTIENEN LOS COEFICIENTES ESTIMADOS DEL BOOTSTRAP
coefi
X = as.matrix(cbind(1,PD6[,c(3,4)])) #sE OBTIENE LA MATRIZ DE DATOS
X
estim = X%*%coefi #SE EVALÚAN LOS DATOS USANDO EL MODELO CON LOS COEFICIENTES ESTIMADOS
estim
residuos = PD6[,1] - estim #SE CALCULAN SUS RESIDUOS
residuos
n = nrow(PD6)
sqrt(sum(residuos^2))/n #SE CALCULA EL RSE

sqrt(sum(modelosinlon$residuals^2))/n

#b)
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

res2 = boot1(PD6[,c(1,3,4)], B = 1000, y = 1, conf = 0.99) #SE EJECUTA EL BOOTSTRAP
coefi2 = as.matrix(res2$modelo) #SE OBTIENEN LOS COEFICIENTES ESTIMADOS DEL BOOTSTRAP
coefi2
estim2 = X%*%coefi2 #SE EVALÚAN LOS DATOS USANDO EL MODELO CON LOS COEFICIENTES ESTIMADOS
estim2
residuos2 = PD6[,1] - estim2 #SE CALCULAN SUS RESIDUOS
residuos2
sqrt(sum(residuos2^2))/n #SE CALCULA EL RSE

#Con Validación Cruzada
#9)
RNGversion(getRversion())
set.seed(40)

r<-100 #NÚMERO DE ITERACIONES
RMSE<-c()
parte<-round(0.8*n)
for(i in 1:r){
  indices<-sample(1:n,parte) #SE EXTRAE UNA MUESTRA ALEATORIA DE TAMAÑO parte
  me<-PD6[indices,c(1,3,4)] #MUESTRA DE ENTRENAMIENTO
  mp<-PD6[-indices,c(1,3,4)] #MUESTRA DE PRUEBA
  modeloe<-lm(TAS~.,data=me) #SE ENTRENA AL MODELO CON LOS DATOS DE ENTRENAMIENTO
  yest<-predict(modeloe,data.frame(mp[,-1])) #SE EVALÚA EL MODELO EN LOS DATOS DE PRUEBA
  resi<-mp$TAS-yest #ERRORES OBTENIDOS DE LA PRUEBA
  RMSE[i] = sqrt(sum(resi^2))/(n-parte) #SE CALCULA EL RMSE DE ESTA ITERACIÓN Y SE GUARDA
}
mean(RMSE)


#CON PRESS
PRESS<-function(datos,y){
  datos<-as.matrix(datos)
  n<-nrow(datos)
  ei<-c()
  for(i in 1:n){
    modelopress<-lm(datos[-i,y]~datos[-i,-y])
    estimado<-sum(modelopress$coef*c(1,datos[i,-y]))
    ei[i]<-datos[i,y]-estimado
  }
  pres<-sum(ei^2)/n
  return(pres)
}

PRESS(PD6[,c(1,3,4)],1)
