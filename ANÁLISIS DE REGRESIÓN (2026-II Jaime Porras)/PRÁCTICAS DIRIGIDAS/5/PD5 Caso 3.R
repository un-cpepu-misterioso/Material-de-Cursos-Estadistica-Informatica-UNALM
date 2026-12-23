PD5$Plataforma = factor(PD5$Plataforma, levels = c("YouTube", "TikTok", "Instagram")) #ESTABLECEMOS LA CATEGORÍA DE REFERENCIA.
PD5$Creador = factor(PD5$Creador, levels = c("Micro","Mid","Macro")) #ESTABLECEMOS LA CATEGORÍA DE REFERENCIA.
View(PD5)

#1)
modelo = lm(Ventas~., data = PD5)
summary(modelo)

modelosinc = lm(Ventas ~ Duración+Espectadores+Click+Descuento+Publicaciones+Emojis+Temperatura, data = PD5)
anova(modelosinc, modelo) #modelo ES MEJOR MODELO QUE modelosinc POR LO QUE AL MENOS UNA V.A CUALITATIVA DEBE SER INCLUIDA.

#2)
modelo.s1 = lm(Ventas~.-Duración, data = PD5)
anova(modelo.s1,modelo) #LA INCLUSIÓN DE DURACIÓN ES SIGNIFICATIVA, POR LO QUE DEBE QUEDARSE.

modelo.s2 = lm(Ventas~.-Espectadores, data = PD5)
anova(modelo.s2,modelo)

modelo.s3 = lm(Ventas~.-Click, data = PD5)
anova(modelo.s3,modelo)

modelo.s4 = lm(Ventas~.-Descuento, data = PD5)
anova(modelo.s4,modelo)

modelo.s5 = lm(Ventas~.-Publicaciones, data = PD5)
anova(modelo.s5,modelo)

modelo.s6 = lm(Ventas~.-Emojis, data = PD5)
anova(modelo.s6,modelo)

modelo.s7 = lm(Ventas~.-Temperatura, data = PD5)
anova(modelo.s7,modelo)

modelo.s8 = lm(Ventas~.-Plataforma, data = PD5)
anova(modelo.s8,modelo)

modelo.s9 = lm(Ventas~.-Creador, data = PD5)
anova(modelo.s9,modelo)

modelo.s10 = lm(Ventas~.-Categoria, data = PD5)
anova(modelo.s10,modelo)

modeloestimado = lm(Ventas~. -Emojis - Temperatura, data = PD5)
summary(modeloestimado)

#3)
library(olsrr)
res = ols_step_all_possible(modelo)
res$result
res
names(res$result)
#R**2_pred
which.max(res$result[,4])
res$result[1023,]$predictors

#Información Bayesiana
which.min(res$result[,10])
res$result[968,]$predictors

#Criterio de Amemiya
which.min(res$result[,14])
res$result[968,]$predictors

#Cp de Mallows
which.min(res$result[,8])
res$result[968,]$predictors

#4)
##----------------- FORWARD -----------------
#FORWARD - AIC
modelo0 = lm(Ventas~1, data = PD5)
ols_step_forward_aic(modelo) #AIC: 5749.150

step(modelo0, direction = "forward", scope = formula(Ventas ~ Duración + Espectadores + Click + Descuento + Publicaciones
                                                     + Emojis + Temperatura + Plataforma + Creador + Categoria))
#AIC: 4895.79
#La función step nos dio un mejor AIC


#FORWARD - SP DE HOCKINGS
ols_hsp(modelo)

res$result[1:10,c(1,2,3,15)] #1era Iteración
modelohsp1 = lm(Ventas ~ Espectadores, data = PD5)
ols_hsp(modelohsp1)

res$result[11:46,c(1,2,3,15)] #2da Iteración
modelohsp2 = lm(Ventas ~ Espectadores + Publicaciones, data = PD5)
ols_hsp(modelohsp2)

res$result[47:167, c(1,2,3,15)]
modelohsp3 = lm(Ventas ~ Espectadores + Publicaciones + Click, data = PD5)
ols_hsp(modelohsp3)

res$result[168:378, c(1,2,3,15)]
modelohsp4 = lm(Ventas ~ Espectadores + Publicaciones + Click + Categoria, data = PD5)
ols_hsp(modelohsp4)

res$result[379:631, c(1,2,3,15)]

##----------------- BOTH -----------------
#BOTH - AIC
ols_step_both_aic(modelo)


#BACKWARD
step(modelo, direction = "backward", trace = F)
modelobackward = lm(Ventas~ Duración+Espectadores+Click+Descuento+Publicaciones+Plataforma+Creador+Categoria, data = PD5)
ols_aic(modelobackward)
ols_mallows_cp(modelobackward, fullmodel = modelo)

#BOTH
step(modelo0, direction = "both", scope = formula(Ventas ~ Duración + Espectadores + Click + Descuento + Publicaciones
                                                  + Emojis + Temperatura + Plataforma + Creador + Categoria))
modeloboth = lm(Ventas ~ Espectadores + Publicaciones + Click + Categoria + Creador + Plataforma + Descuento + Duración, data = PD5)
ols_aic(modeloboth)
ols_mallows_cp(modeloboth, fullmodel = modelo)
