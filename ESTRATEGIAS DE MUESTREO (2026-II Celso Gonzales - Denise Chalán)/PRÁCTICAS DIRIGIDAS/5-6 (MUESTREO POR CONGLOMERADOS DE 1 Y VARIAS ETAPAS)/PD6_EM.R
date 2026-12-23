SE<-read_xlsx("PD6.xlsx") 
SE<-as.data.frame(SE)

###################
#Datos preliminares
###################

N<-nrow(SE)  ; N  # Total de elementos en la población (total de departamentos)

M<-table(SE[,1])[1]   ; M  # Tamaño de cada conglomerado o tamaño (numero de departamentos por piso/conglomerado)
# promedio del conglomerado (N/NI)

NI<-N/M  # Total de conglomerados en la población (10 torres con 4 pisos cada uno (hace un total de 40 pisos/conglomerados))
nI<-9       # nI=sI Tamaño de muestra (número de pisos/conglomerados seleccionados en la muestra)
m<-nI*M     # M*nI  Total de elementos seleccionados en la muestra (9 pisos con 6 departamentos cada uno (hacen un total de 54 departamentos))
piI<-nI/NI     # piI = nI/NI   probabilidad de inclusión 


##########
#Seleccion
##########

set.seed(25)
mue<-sort(sample(1:NI,nI))
SEm<-SE[SE[,1]%in%mue, ]
attach(SEm)

#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# a) Estimacion

#Media

ty <- sum(SEm$Agua) 
typi_media <- ((NI/nI)*ty)/N ; typi_media
eetypi_media<-sqrt(((NI^2)/nI)*(1-piI)*var(tapply(Agua,Piso,sum)))/N
LI1<-typi_media-qnorm(1-0.04/2)*eetypi_media
LS1<-typi_media+qnorm(1-0.04/2)*eetypi_media
c(LI1,LS1)

#Proporcion:
qi<-tapply(Alquiler,Piso,mean)
pi<-1-qi
pc1<-mean(pi)
eepc1<-sqrt((1-piI)*var(pi)/nI)
LI2<-pc1-qnorm(1-0.04/2)*eepc1
LS2<-pc1+qnorm(1-0.04/2)*eepc1
c(LI2,LS2)

#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

# b) 

# Coeficiente de correlacion intraconglomerados:

anva<-anova(lm(Agua~as.factor(Piso)))
SCDC<-anva[2,2]
SCTo<-anva[1,2]+SCDC
rho<-1-(M/(M-1))*(SCDC/SCTo); rho

# Coeficiente de homogeneidad (CV)

CVtypi<-(eetypi_media/typi_media)*100; CVtypi

#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

# c) Efecto del Diseño:
DEFF<-1+rho*(M-1); DEFF

#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

# d) Tamaño de muestra para que el MAS y el MpC sean equivalentes:
mMSA<-ceiling(m/DEFF); mMSA

#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

# e) Tamaño de muestra para un proximo estudio:

V0<-(0.02*typi_media)^2
s2n<-var(tapply(Agua,Piso,mean))
n0<-s2n/V0
n0/(1+n0/NI)
