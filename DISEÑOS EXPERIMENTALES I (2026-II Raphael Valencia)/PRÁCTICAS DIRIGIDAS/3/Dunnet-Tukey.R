DatosPD3$Dieta = as.factor(DatosPD3$Dieta)
modelo = aov(Tiempo~Dieta, data = DatosPD3)
TukeyHSD(modelo)

library(multcomp)
tukey_completo = glht(modelo, linfct = mcp(Dieta = "Tukey"))
summary(tukey_completo)

dunnet = glht(modelo, linfct = mcp(Dieta = "Dunnet"))
summary(dunnet)
