modelo = lm(mpg ~., data = Caso3)
modelo
modeloN = lm(mpg~ sp+wt+hp, data = Caso3)
modeloN


c2 = which(abs(rstandard(modeloN)) > 2)
c2
c3 = which(abs(rstudent(modeloN)) > 2)
c3

which.max(rstandard(modeloN))
which.max(rstudent(modeloN))
#Se elimina el que tiene el mayor error, es decir, 8.

modelow8 = lm(mpg~ sp+wt+hp, data = Caso3[-8,])
library(olsrr)
ols_pred_rsq(modeloN)*100
summary(modeloN)$sigma
ols_pred_rsq(modelow8)*100
summary(modelow8)$sigma

modelow1_8 = lm(mpg~ sp+wt+hp, data = Caso3[-c(1,8),])
ols_pred_rsq(modelow1_8)*100
summary(modeloN)$sigma
