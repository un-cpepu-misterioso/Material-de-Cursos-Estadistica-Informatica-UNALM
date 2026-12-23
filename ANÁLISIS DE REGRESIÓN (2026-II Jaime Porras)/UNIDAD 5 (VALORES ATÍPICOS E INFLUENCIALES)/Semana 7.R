#1. Matriz de dispersión
pairs(Caso5)

#2. Estimar el modelo
modelo1<-lm(puntuacion~.,data=Caso5)
summary(modelo1)
modelo2<-lm(puntuacion~empleados+RSE+CO2+renovable,data=Caso5)
summary(modelo2)

#3. Supuestos
shapiro.test(modelo2$residuals)
library(lmtest)
bptest(modelo2)
dwtest(modelo2,alternative="t")
library(car)
vif(modelo2)
plot(modelo2)


#Leverange
hii<-hatvalues(modelo2) #Se calculan los valores de la matriz sombrero
hii
p<-sum(hii) #Se suma el total de todos sus elementos
p #Es igual al total de número de coeficientes estimados
n<-nrow(Caso5)

2*(p/n) ##Podemos aplicar el criterio debido a que es menor o igual que 1
c1<-which(abs(hii)>2*p/n)#Se aplica el criterio y se guardan las observaciones en c2
c1##La observación 27 PODRÍA ser influencial






#Residuos Estandarizados (r_i)
re<-rstandard(modelo2) #Se calculan los residuos estándar
re
c2<-which(abs(re)>2)#Se aplica el criterio y se guardan las observaciones en c2
c2 ##Las observaciones 36, 42, 93 y 94 SON outliers y PODRÍAN ser influenciales

library(olsrr)
ols_plot_resid_stand(modelo2)






#Residuos Estudentizados (t_i)
res<-rstudent(modelo2)
c3<-which(abs(res)>2)
c3






#Extrapolación oculta
# Se basa en identificar los datos fuera del cascarón o nube de datos, para calificarlos como atípicos o influenciales
#Se siguen los siguientes pasos
#1. Calcular la matriz H
#2. Identificar hmax el valor máximo de los elementos de la matriz H
#3. Calcular H00 = x_0 (X**t X)**-1 x_0**t que es un valor escalar producto de una multiplicación de matrices
#   con x_0=(1,x_1,x_2,...,x_k)**t un vector de la n-ésima observación
#4. Si h00 > hmax entonces el punto n puede estar fuera del cascarón
X<-as.matrix(cbind(1,Caso5[,2:5]))
x1<-as.matrix(X[1,])
hmax<-max(hii)
eo1<-t(x1)%*%solve(t(X)%*%X)%*%x1 #Valor escalar
eo1>hmax #La primera observación no es punto fuera del cascarón
eo1

n<-nrow(X)
resul<-c()
for(i in 1:n){ #Se calcula h00 para cada observación
  resul[i]<-t(X[i,])%*%solve(t(X)%*%X)%*%X[i,]
}
c4<-which(resul>hmax) #Se calculan los posibles valores influenciales
c4





#Distancia de Cook
#La distancia de Cook mide el impacto que tiene una observación al ser retirada del modelo. Una distancia de Cook
#grande en una observación implica que este tiene un gran peso en la estimación del modelo.
#D_i es la distancia de Cook de la i-ésima observación y si D_i > F_(0.5,p,n-p), entonces esa observación ES influencial.
D_i<-cooks.distance(modelo2) #Se calculan las distancia de cooks de todas las observaciones
which(D_i > 1) #Se verifica qué observaciones no tienen valores mayores que 1, debido a que esto implica que si o si se califiquen como valores influenciales.
c5<-which(D_i>qf(0.5,p,n-p))
c5 #NO hay valores influenciales






#DFFITS
#Los DFFITS miden la influencia de la eliminación de la i-ésima observación en la predicción del modelo
#Dependiendo del signo del DFFIT, un signo positivo indica que la observación aumenta el valor de la predicción del modelo,
#mientras que un signo negativo todo lo contrario.
DFFITS<-dffits(modelo2)
ref2<-2*sqrt(p/n)
c6<-which(abs(DFFITS)>ref2)
c6 #Es necesario EXAMINAR las observaciones 30, 36, 42, 58, 93, 94.





#DFBETAS
#Los DFBETAS mide cuánto cambia el j-ésimo coeficiente de regresión \beta_j en unidades de desviación estándar, si
#se quita la i-ésima observación.
DFBETAS<-dfbetas(modelo2)
ref3<-2/sqrt(n)
res2<- abs(DFBETAS[,-1])>ref3 #El -1 es para quitar los DFBETAS del intercepto
res2 #El valor de TRUE y FALSE en cada observación indica si la observación influye de manera significativa en el
#j-ésima coefciente de regresión
c7<-which(apply(res2,1,sum)>2) #Se buscan las observaciones con más de 2 TRUES
c7





#COVRATIO
covr<-covratio(modelo2)
c8<-which(covr>1+3*p/n | covr<1-3*p/n)
c8






#Resumen
intersect(c3,c6) #Vemos qué observaciones coinciden en que son influenciales en c3 y c6

final<-c(c1,c2,c3,c4,c6,c7,c8) #Vemos qué observaciones coinciden en todos los criterios.

table(final) #Vemos las frecuencias en que cada observación es influencial en cada criterio.

#Comparación datos completos y sin observación 93
summary(modelo2)$sigma
ols_pred_rsq(modelo2)*100

modelo2s<-lm(puntuacion~empleados+RSE+CO2+renovable,
             data=Caso5[-93,])
summary(modelo2s)$sigma
ols_pred_rsq(modelo2s)*100
shapiro.test(modelo2s$residuals)
bptest(modelo2s)
dwtest(modelo2s,alternative="t")
vif(modelo2s)

#Creacion de una función
micv<-function(datos){
  cv<-sd(datos)*100/abs(mean(datos))
  return(cv)
}

micv(Caso5$puntuacion)
