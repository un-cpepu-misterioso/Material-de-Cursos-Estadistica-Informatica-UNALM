########1)

#a)
PD5$Plataforma = factor(PD5$Plataforma, levels = c("2","1","3"))
PD5$Estilo = factor(PD5$Estilo, levels = c("1","2","3","4","5"))

modelo = lm(Ingresos ~ Seguidores + Publicaciones + Interacción + Activo + Plataforma + Edad + Estilo + Patrocinadores, data = PD5)


#b)
summary(modelo)
#VARIABLES SIGNIFICATIVAS: Seguidores, Publicaciones, Interacción, Plataforma

#c)
modelovar1 = lm(Ingresos ~. -Seguidores, data = PD5)
anova(modelovar1, modelo)
#Seguidores ES SIGNIFICATIVA

modelovar2 = lm(Ingresos ~. -Publicaciones, data = PD5)
anova(modelovar2, modelo)
#Publicaciones ES SIGNIFICATIVA

modelovar3 = lm(Ingresos ~. -Interacción, data = PD5)
anova(modelovar3, modelo)
#Interacción ES SIGNIFICATIVA

modelovar4 = lm(Ingresos ~. -Activo, data = PD5)
anova(modelovar4, modelo)
#Activo NO ES SIGNIFICATIVA

modelovar5 = lm(Ingresos ~. -Plataforma, data = PD5)
anova(modelovar5, modelo)
#Plataforma ES SIGNIFICATIVA

modelovar6 = lm(Ingresos ~. -Edad, data = PD5)
anova(modelovar6, modelo)
#Edad NO ES SIGNIFICATIVA

modelovar7 = lm(Ingresos ~. -Estilo, data = PD5)
anova(modelovar7, modelo)
#Estilo NO ES SIGNIFICATIVA

modelovar8 = lm(Ingresos ~. -Patrocinadores, data = PD5)
anova(modelovar8, modelo)
#Patrocinadores NO ES SIGNIFICATIVA

#VARIABLES SIGNIFICATIVAS: Seguidores, Publicaciones, Interacción, Plataforma

#######2)
#a)
library(olsrr)
res = ols_step_all_possible(modelo)
res$result
names(res$result)

#RMSE
which.min(res$result[,6])
res$result[255,]
#MODELO 255: rmse = 4.682858

#CP DE MALLOWS
which.min(res$result[,8])
res$result[93,]
#MODELO 93: cp = 2.888469

#SP DE HOCKING
which.min(res$result[,15])
res$result[93,]
#MODELO 93: hsp = 0.04528892

#b)

#MODELO ELEGIDO: EL MODELO 93 ES ELEGIDO DEBIDO A QUE CUMPLE CON LA MINIMIZACIÓN DE 2 DE 3 MÉTRICAS,
#POR LO QUE EL MODELO GANA BAJO ESE CRITERIO.

#######3)
modelo0 = lm(Ingresos ~ 1, data = PD5)
form = formula(Ingresos ~ Seguidores + Publicaciones + Interacción + Activo + Plataforma + Edad + Estilo + Patrocinadores)
#Backward
step(modelo, direction = "backward", trace = F)

#Forward
step(modelo0, direction = "forward", scope = form, trace = F)

#Both
step(modelo0, direction = "both", scope = form, trace = F)

modelostep = lm(Ingresos ~ Interacción + Seguidores + Plataforma + Publicaciones, data = PD5)
shapiro.test(modelostep$residuals)
bptest(modelostep)
dwtest(modelostep, alternative = "t")
