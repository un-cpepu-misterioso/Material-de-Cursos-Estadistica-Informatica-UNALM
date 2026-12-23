library(dplyr)
datos = DatosPD3 %>% filter(Dieta %in% c("B","D"))
t.test(Tiempo ~ Dieta, alternative = "greater", data = datos, var.equal = T)
