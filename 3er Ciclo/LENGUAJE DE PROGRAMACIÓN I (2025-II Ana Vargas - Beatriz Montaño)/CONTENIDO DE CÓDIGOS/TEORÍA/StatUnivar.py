import math

def leeLista(n):
 NuevaLista = []
 for i in range(n):
  num = float(input("Ingrese un número a la lista: "))
  NuevaLista.append(num)
 return NuevaLista

def media(datos):
 n = len(datos)
 if n!=0:
  suma = 0
  for i in datos:
   suma+=i
  return suma/n
 else:
  return None
 
def varianza(datos):
 n = len(datos)
 if n > 1:
  suma = 0
  for i in datos:
   suma+=i**2
  VARIANZA = (suma-n*media(datos))/(n - 1)
  return VARIANZA
 elif n == 1:
  return 0
 else:
  return None

def mediana(datos):
 n = int(len(datos))
 if n !=0:
  datosordenados = []
  menor = datos[0]
  indice = 0
  i = 0
  Activ = 0
  rev = 0
  while(Activ == 0):
   i = 0
   while(i < n):
    if datos[i] != "NO HAY":
     if menor >= datos[i]:
      menor = datos[i]
      indice = i
    i+=1
   datosordenados.append(menor)
   datos[indice] = "NO HAY"
   i = 0
   rev = 1
   while(i < n):
    if datos[i] != "NO HAY":
     menor = datos[i]
     rev = 0
    i+=1
   if rev == 1:
    Activ = 1

  if n%2 == 0:
   MEDIANA = (datosordenados[int(n/2 - 1)] + datosordenados[int((n/2))])/2
  else:
   MEDIANA = datosordenados[int((n+1)/2 - 1)]
  return MEDIANA

 else:
  return None
     
def percentil(datos,perc):
 n = int(len(datos))
 if n !=0:
  datosordenados = []
  menor = datos[0]
  indice = 0
  i = 0
  Activ = 0
  rev = 0
  while(Activ == 0):
   i = 0
   while(i < n):
    if datos[i] != "NO HAY":
     if menor >= datos[i]:
      menor = datos[i]
      indice = i
    i+=1
   datosordenados.append(menor)
   datos[indice] = "NO HAY"
   i = 0
   rev = 1
   while(i < n):
    if datos[i] != "NO HAY":
     menor = datos[i]
     rev = 0
    i+=1
   if rev == 1:
    Activ = 1
    
  posi = perc*(n + 1)
  corr = posi - 1

  if corr >=0 and (math.floor(corr) + 1) <= (n - 1):
   PERCENTIL = datosordenados[int(math.floor(corr))] + ((corr) - math.floor(corr))*(datosordenados[int(math.floor(corr) + 1)] - datosordenados[int(math.floor(corr))])
  else:
   if corr < 0:
    PERCENTIL = datosordenados[0]

   if (math.floor(corr) + 1) > (n - 1):
    PERCENTIL = datosordenados[-1]

  return PERCENTIL

 else:
  return None


def moda(datos):
 n = len(datos)
 veces = 0
 if n > 1:
  mayor = datos[0]
  menor = datos[0]
  i = 0
  while(i < len(datos)):
   if mayor < datos[i]:
    mayor = datos[i]
   if menor > datos[i]:
    menor = datos[i]
   i+=1
  frecuenciamodal = 0
  MODA = []
  contador = 0
  num = menor
  while(num <= mayor):
   contador = 0
   for i in datos:
    if i == num:
     contador+=1
   if contador > frecuenciamodal:
    if frecuenciamodal == 0:
     veces+=contador
    frecuenciamodal = contador
    MODA = [num]
   elif contador == frecuenciamodal and contador !=0:
    MODA.append(num)
    veces+=contador
   num+=1
  if veces != n and frecuenciamodal !=1:
   return MODA
  else:
   if frecuenciamodal!=1:
    return MODA
   else:
    return ["No existe la moda en este conjunto de datos"]
 else:
  if n == 1:
   return datos
  else:
   return None



def cAsimetria(datos):
 suma = 0
 n = len(datos)
 if n !=0:
  desviacion = (varianza(datos))**0.5
  for i in datos:
   suma+=(i - media(datos))**3
  return suma/(n*(desviacion**3)) - 3
 else:
  return None
 
def curtosis(datos):
 n = len(datos)
 if n !=0:
  desviacion = (varianza(datos))**0.5
  suma = 0
  for i in datos:
   suma+=(i - media(datos))**4
  return suma/(n*(desviacion**4)) - 3
 else:
  return None

