def imprimir(nombre):##DEFINE UNA FUNCION
    print("¡Hola!, " + str(nombre))
    p = "¡Hola!, " + str(nombre)
    return(p)

"""
imprimir("Carlos")##EJECUTA LA FUNCION
string = imprimir("Fernando")##EJECUTA LA FUNCION Y GUARDA EL VALOR RETORNADO EN STRING
"""

##------Ejemplo------
"""
def potencia(numero,exponente):
 return numero**exponente


print(potencia(-1,0.5))
"""
##------Ejemplo------
"""
def calculadora(numero1,numero2,operacion):
 if operacion == "Suma":
  return numero1 + numero2
 else:
  if operacion == "Resta":
   return numero1 - numero2
  else:
   if operacion == "Multiplicacion":
    return numero1*numero2
   else:
    if operacion == "Division" and numero2 !=0:
     return numero1/numero2
    else:
     return "NO SE PUEDE DIVIDIR ENTRE CERO"

print(calculadora(1,2,"Suma"))
"""
##------Ejemplo------
"""
def calculadora2():
 print("1: Sumar")
 print("2: Restar")
 print("3: Multiplicar")
 print("4: Dividir")
 opcion = float(input("Elige una de las 4 opciones (1-4): "))
 sumacalc = 0
 if opcion == 1:
  numeros = input("Inserta 2 números separados en comillas: ").split(",")
  numeros = [float(num) for num in numeros]
  return "La suma de 2 números es: " + str(numeros[0] + numeros[1])
 if opcion == 2:
  numeros = input("Inserta 2 números separados en comillas: ").split(",")
  numeros = [float(num) for num in numeros]
  return "La resta de 2 números es: " + str(numeros[0] - numeros[1])
 if opcion == 3:
  numeros = input("Inserta 2 números separados en comillas: ").split(",")
  numeros = [float(num) for num in numeros]
  return "La multiplicacion de 2 números es: " + str(numeros[0]*numeros[1])
 if opcion == 4:
  activ = 0
  while(activ == 0):
   numeros = input("Inserta 2 números separados en comillas (el segundo número debe ser diferente de cero): ").split(",")
   numeros = [float(num) for num in numeros]
   if numeros[1] == 0:
    print("Por favor, el segundo número debe ser diferente de cero.")
   else:
    return "La division de 2 números es: " + str(numeros[0]/numeros[1])
    activ = 1
 
print(calculadora2())
"""
##------Ejemplo------
def medidas(*datosnord):
 ##ORDEN DE LOS DATOS
 datosnord = list(datosnord)
 contador = 0
 indicedatos = 0
 indiceaborrar = 0
 LONGITUDINICIAL = len(datosnord)
 men = datosnord[0]
 datos = []
 while(contador < LONGITUDINICIAL):
  indicedatos = 0
  men = datosnord[0]
  indiceaborrar = 0
  while(indicedatos < len(datosnord)):
   if men > datosnord[indicedatos]:
    men = datosnord[indicedatos]
    indiceaborrar = indicedatos
   indicedatos+=1
  datos.append(men)
  contador+=1
  datosnord.pop(indiceaborrar)

 ##MEDIA DE LOS DATOS
 suma = 0
 for i in datos:
  suma+=i
 MEDIA = suma/len(datos)

 ##MEDIANA DE LOS DATOS
 suma = 0
 if len(datos)%2 == 0:
  for indice,i in enumerate(datos):
   if (indice + 1) == (len(datos)*0.5) or (indice + 1) == (len(datos)*0.5) + 1:
    suma+=i
  MEDIANA = suma/2
 else:
  for indice,i in enumerate(datos):
   if (indice + 1) == (len(datos) + 1)/2:
    suma = i
    break
  MEDIANA = suma

 ##VARIANCIA MUESTRAL DE LOS DATOS
 suma = 0
 for i in datos:
  suma+= i**2

 if len(datos) !=1:
  VARIANCIA = (suma - len(datos)*(MEDIA**2))/(len(datos) - 1)
 else:
  VARIANCIA = 0
 ##DESVIACIÓN ESTÁNDAR DE LOS DATOS
 DESVIACION_ESTANDAR = VARIANCIA**0.5
 ##COEFICIENTE DE VARIACIÓN DE LOS DATOS
 if MEDIA !=0:
  CV = str(round((DESVIACION_ESTANDAR/abs(MEDIA))*100,3)) + " %"
 else:
  CV = "No hay"
 print("La media de los datos es: " + str(round(MEDIA,3)) + "\nLa mediana de los datos es: " + str(round(MEDIANA,3)) + "\nLa variancia de los datos es: " + str(round(VARIANCIA,3)) + "\nLa desviación estándar de los datos es: " + str(round(DESVIACION_ESTANDAR,3)) + "\nEl coeficiente de variación de los datos es: " + CV)

medidas(14,13,16,15,14,17,18,12,13)


##------Ejemplo------ DICCIONARIOS
"""
diccionariofacultades = {"Agronomía": "Departamento de Fitotecnia", "Ciencias": "Departamento de Matemática, Departamento de Física y Metereología, Departamento de Biología, Departamento de Química"}
print(diccionariofacultades)
"""
