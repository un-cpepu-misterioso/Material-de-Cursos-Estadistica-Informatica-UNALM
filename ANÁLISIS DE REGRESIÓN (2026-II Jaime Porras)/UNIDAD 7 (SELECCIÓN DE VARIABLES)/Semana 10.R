#La búsqueda del mejor modelo también tiene que ver con qué variables explican mejor nuestro efecto. Siempre hay
#que buscar eliminar la menor cantidad de variables de nuestros datos.

#MÉTODO ANIDADOS
#Modelo Estimado
modelo1<-lm(Y~.,data=Caso7)
modelo1
summary(modelo1)

modelo2<-lm(Y~X1+X6+X7,data=Caso7) ##SE FILTRAN LAS VARIABLES NO SIGNIFICATIVAS, X1 SE EVALÚA SU EXCLUSIÓN DEBIDO
#A QUE RASPA AL NIVEL DE SIGNIFICANCIA
summary(modelo2)
modelo3<-lm(Y~X6+X7,data=Caso7)
summary(modelo3)
anova(modelo3,modelo2) #SE RECHAZA H0, POR LO QUE X1 DEBE SER INCLUIDA Y EL MODELO2 ES MEJOR

library(car)
library(lmtest)
vif(modelo2)
shapiro.test(modelo2$residuals)
bptest(modelo2)
dwtest(modelo2, alternative = "t")
summary(modelo2)$sigma
summary(modelo2)$adj.r*100
library(olsrr)
ols_pred_rsq(modelo2)*100



#Evaluación de criterios (NUEVAS MÉTRICAS PARA OBSERVAR CÓMO CAMBIAN LOS MODELOS SEGÚN ELIJAMOS LAS VARIABLES)
#1. R2
summary(modelo1)$r.sq*100
summary(modelo2)$r.sq*100
summary(modelo3)$r.sq*100

#2. R2adj
summary(modelo1)$adj.r*100
summary(modelo2)$adj.r*100
summary(modelo3)$adj.r*100

#3. CME
summary(modelo1)$sigma^2
summary(modelo2)$sigma^2
summary(modelo3)$sigma^2

#4. R2 pred
library(olsrr)
ols_pred_rsq(modelo1)*100
ols_pred_rsq(modelo2)*100
ols_pred_rsq(modelo3)*100

#5. FPE
ols_fpe(modelo1)
ols_fpe(modelo2)
ols_fpe(modelo3)

#6. AIC
ols_aic(modelo1)
ols_aic(modelo2)
ols_aic(modelo3)

#7.Cp Mallows
ols_mallows_cp(modelo1,fullmodel = modelo1)
ols_mallows_cp(modelo2,fullmodel = modelo1)
ols_mallows_cp(modelo3,fullmodel = modelo1)

#7.Sp de Hockings
ols_hsp(modelo1)
ols_hsp(modelo2)
ols_hsp(modelo3)



#METODOS COMPUTACIONALES
#2.1 Método de Mejores Subconjuntos
#El número de modelos
k<-ncol(Caso7)-1
2^k-1

res<-ols_step_all_possible(modelo1) ##CALCULA TODOS LOS POSIBLES MODELOS QUE SE PUEDEN REALIZAR CON LAS VARIABLES
res$result
#mindex: Una etiqueta numérica para el modelo evaluado.
#n: Número de variables predictorias que tiene el modelo
#predictors: Qué variables predictorias posee el modelo
#El resto son las métricas
plot(res)

#Si utilizamos como criterio el Cp Mallows
which.min(res$result[,8]) #BUSCAR EL MODELO CON MENOR CP DE MALLOWS
res$result[386,] #RESULTÓ EL MODELO 386, LO BUSCAMOS

#Si utilizamos como criterio el AIC
which.min(res$result[,9]) #BUSCAR EL MODELO CON MENOR AIC
res$result[638,] #RESULTÓ EL MODELO 638, LO BUSCAMOS

#Si utilizamos como criterio el R**2_pred
which.max(res$result[,7]) #BUSCAR EL MODELO CON MAYOR R**2_pred
res$result[386,] #RESULTÓ EL MODELO 386, LO BUSCAMOS

#Si utilizamos como criterio el R**2_adj
which.max(res$result[,5]) #BUSCAR EL MODELO CON MAYOR R**2_adj
res$result[848,] #RESULTÓ EL MODELO 848, LO BUSCAMOS



#2.2 Método por pasos
#a) Backward (PARTE DEL MODELO COMPLETO Y VA QUITANDO VARIABLES CON PRUEBA Y ERROR PARA ENCONTRAR EL MEJOR)
step(modelo1,direction = "backward")
#trace = F no muestra los pasos solo el modelo final
step(modelo1,direction = "backward",trace=F)
modelo2<-lm(Y ~ X1 + X6 + X7 + X8 + X9 + X10, data = Caso7)

library(MASS)
stepAIC(modelo1,direction = "backward") #REALIZA EL BACKWARD EN BASE AL AIC

ols_step_backward_aic(modelo1)
ols_step_backward_sbc(modelo1) #REALIZA EL BACKWARD EN BASE AL SBC (Criterio Bayesiano)

library(car)
vif(modelo2)
shapiro.test(modelo2$residuals)
library(lmtest)
bptest(modelo2)
dwtest(modelo2,alternative="t")



#b) Forward (PARTE DE MODELO CONSTANTE Y VA INCLUYENDO VARIABLES CON PRUEBA Y ERROR HASTA ENCONTRAR EL MEJOR)
horizonte<-formula(Y~X1+X2+X3+X4+X5+X6+X7+X8+X9+X10) #DEFINIMOS EL MODELO HORIZONTE (LAS VARIABLES A EVALUAR)
modelo0<-lm(Y~1,data=Caso7) #PARTIMOS DEL MODELO CONSTANTE
step(modelo0, trace=T, direction="forward", scope=horizonte) #HACER EL FORWARD



#c) Both (EVALÚA QUÉ VARIABLES INCLUÍDAS EN PASOS ANTERIORES PUEDEN SER EXCLUIDAS AL AGREGAR UNA NUEVA VARIABLE)
step(modelo0, trace=T, direction="both", scope=horizonte) #PARTE IGUAL QUE EL FORWARD


#Con variables categóricas
library(olsrr)
casoc<-Caso6[,1:7]
modelo1<-lm(puntuacion~.,data=casoc)
ols_fpe(modelo1)
n<-nrow(casoc)
pc<-ncol(casoc)
CME<-summary(modelo1)$sigma^2
CME*((n+pc)/n)

Caso6$sector<-factor(Caso6$sector)
Caso6$ubicacion<-factor(Caso6$ubicacion)
modelo2<-lm(puntuacion~.,data=Caso6)
ols_fpe(modelo2)
n<-nrow(Caso6)
pc<-ncol(Caso6)
CME<-summary(modelo2)$sigma^2
CME*((n+pc)/n)

res<-ols_step_all_possible(modelo2)
res$result



#Validación Cruzada
set.seed(20)
indicese<-sample(1:n,70,replace=F)
me<-casoc[indicese,]
mp<-casoc[-indicese,]
np<-nrow(mp)

modelo<-lm(puntuacion~.,data=Caso6)
summary(modelo)$sigma

model1<-lm(puntuacion~.,data=me)
yes<-predict(model1,data.frame(mp[,-1]))
resi<-mp[,1]-yes
SCE<-sum(resi^2)
RCME<-sqrt(SCE/(np-6-1))


#R veces
vcr<-function(datos,r,y){
CME<-c()
n<-nrow(datos)
k<-ncol(datos)-1
parte<-round(0.7*n)
np<-n-parte
for(i in 1:r){
indicese<-sample(1:n,parte)
me<-datos[indicese,]
mp<-datos[-indicese,]
#res<-as.vector(data.frame(me[,y]))
model1<-lm(puntuacion~.,data=me)
yes<-predict(model1,data.frame(mp[,-1]))
resi<-mp[,1]-yes
SCE<-sum(resi^2)
CME[i]<-sqrt(SCE/(np-k-1))
  }
return(mean(CME))
}

vcr(casoc,r=1000,y=1)

datos<-casoc
