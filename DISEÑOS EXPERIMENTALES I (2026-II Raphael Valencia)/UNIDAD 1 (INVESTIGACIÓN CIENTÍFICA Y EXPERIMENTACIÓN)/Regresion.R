#Diseños Experimentales
#Clase_1
#Analisis de Regresion Lineal Simple
#Leyendo datos
#Diagrama de Dispersion
plot(Precio ~ Antiguedad, data = datos, main = "Gráfico de dispersión", 
     pch = 21, bg = "red")
#Modelo de Regresion Lineal Simple
modelo <- lm(Precio ~ Antiguedad, data = datos)
summary(modelo)
#Rpta: Y = 52.9251 - 0.7679X
#r_cuadrado = 74.58%
#Fc = 41.08, pvalor = 1.63e-05
#Verificando supuesto de normalidad de errores
library(nortest)
ad.test(residuals(modelo))
#Rpta: A=0.31006 , pvalor = 0.5189
anova(modelo)
cor(datos)
#Rpta: r =-0.8635996

