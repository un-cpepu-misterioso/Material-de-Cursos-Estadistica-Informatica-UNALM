##------Ejercicio 5------##
"""
matriza = [[3,6,4],[2,3,6]]
matrizb = [[2,5,6],[1,5,-4]]
filasa = len(matriza)
columnasa = len(matriza[0])
filasb = len(matrizb)
columnasb = len(matrizb[0])

if columnasa == columnasb and filasa == filasb:
 i = 0
 j = 0
 matriznueva = []
 filaaagregar = []
 elementonuevo = 0
 while(i < filasa):
  j = 0
  filaaagregar = []
  while(j < columnasa):
   elementonuevo = matriza[i][j] + matrizb[i][j]
   filaaagregar.append(elementonuevo)
   j+=1
  matriznueva.append(filaaagregar)
  i+=1
 print(matriznueva)
else:
 print("No se pueden sumar las matrices")
"""
##------Ejercicio 6------##
"""
fil = int(input("Ingrese el número de filas de la matriz: "))
col = int(input("Ingrese el número de columnas de la matriz: "))
matriz = []
filaaagregar = []
i = 0
j = 0
elementonuevo = 0
while(i < fil):
 j = 0
 filaaagregar = []
 while(j < col):
  elementonuevo = float(input("Ingrese el elemento de la fila " + str(i + 1) + " y la columna " + str(j + 1) + " de la matriz: "))
  filaaagregar.append(elementonuevo)
  j+=1
 matriz.append(filaaagregar)
 i+=1

print(matriz)

escalar = float(input("Ingrese un escalar a multiplicar a la matriz: "))

matriznueva = []
filaaagregar = []
elementonuevo = 0
i = 0
j = 0
while(i < fil):
 j = 0
 filaaagregar = []
 while(j < col):
  elementonuevo = escalar*matriz[i][j]
  filaaagregar.append(elementonuevo)
  j+=1
 matriznueva.append(filaaagregar)
 i+=1

print(matriznueva)
"""
##------Ejercicio 7------##
"""
fil = int(input("Ingrese el número de filas de la matriz: "))
col = int(input("Ingrese el número de columnas de la matriz: "))
matriz = []
filaaagregar = []
i = 0
j = 0
elementonuevo = 0
while(i < fil):
 j = 0
 filaaagregar = []
 while(j < col):
  elementonuevo = float(input("Ingrese el elemento de la fila " + str(i + 1) + " y la columna " + str(j + 1) + " de la matriz: "))
  filaaagregar.append(elementonuevo)
  j+=1
 matriz.append(filaaagregar)
 i+=1

print(matriz)

matriznueva = []
filaaagregar = []
elementonuevo = 0
i = 0
j = 0

while(j < col):
 i = 0
 filaaagregar = []
 while(i < fil):
  filaaagregar.append(matriz[i][j])
  i+=1
 matriznueva.append(filaaagregar) 
 j+=1
print(matriznueva)
"""

##------Ejercicio 8------##
"""
fil = int(input("Ingrese el número de filas de la matriz: "))
col = int(input("Ingrese el número de columnas de la matriz: "))
matriz = []
filaaagregar = []
i = 0
j = 0
elementonuevo = 0
while(i < fil):
 j = 0
 filaaagregar = []
 while(j < col):
  elementonuevo = float(input("Ingrese el elemento de la fila " + str(i + 1) + " y la columna " + str(j + 1) + " de la matriz: "))
  filaaagregar.append(elementonuevo)
  j+=1
 matriz.append(filaaagregar)
 i+=1

print(matriz)

sumadefilas = []
sumanumero = 0
i = 0
j = 0
while(i < fil):
 sumanumero = 0
 j = 0
 while(j < col):
  sumanumero+=matriz[i][j]
  j+=1
 sumadefilas.append(sumanumero)
 i+=1

print(sumadefilas)
"""
##------Ejercicio 9------##
"""
matriza = [[3,4,5],[1,4,-4]]
matrizb = [[3,4],[5,2],[-13,1]]
filasa = len(matriza)
columnasa = len(matriza[0])
filasb = len(matrizb)
columnasb = len(matrizb[0])

matriznueva = []
filaaagregar = []
sumaelemento = 0

if columnasa == filasb:
 for i in range(filasa):
  filaaagregar = []
  for j in range(columnasb):
   sumaelemento = 0
   for suma in range(columnasa):
    sumaelemento += matriza[i][suma]*matrizb[suma][j]
   filaaagregar.append(sumaelemento)
  matriznueva.append(filaaagregar)
else:
 print("No se pueden multiplicar las matrices")

print(matriznueva)
"""

##------Ejercicio 10 CAIRO 229 Ej 4.1-------##
"""
activ = 0
while(activ == 0):
 numeroelementos = int(input("Ingrese el número de elementos a agregar en el vector (entre 1 y 500): "))
 if numeroelementos >=1 and numeroelementos <= 500:
  activ = 1
 else:
  print("Por favor, ingrese el número de elementos pedido correctamente.")

arreglo = []
elementoagregar = 0

for i in range(numeroelementos):
 elementoagregar = float(input("Ingrese el elemento a agregar: "))
 arreglo.append(elementoagregar)

print(arreglo)

arreglonuevo = []
elementotomado = 0
vacio = 0
comprobante = 1
cc = 0
while(vacio == 0):
 cc = 0
 for i in arreglo:
  if cc == 0 and i != "QUITADO":
    elementotomado = i
    cc = 1

 for i in range(len(arreglo)):
  if arreglo[i] == elementotomado:
   arreglo[i] = "QUITADO"
 arreglonuevo.append(elementotomado)

 comprobante = 1
 for i in arreglo:
  if i != "QUITADO":
   comprobante = 0
 if comprobante == 1:
  vacio = 1


print(arreglonuevo)
"""

##------Ejercicio 11 CAIRO 236 Ej 4.3------##
"""
votos = [1,5,5,7,5,1,12,10,7,1,7,5,8,1,5,-1]
numerovotos = [0,0,0,0,0,0,0,0,0,0,0,0]
i = 0
for p in range(12):
 i = 0
 while(votos[i] != -1):
  if votos[i] == p + 1:
   numerovotos[p] +=1
  i+=1
  
may = 0
candidato = 1
suma = 0
for i in range(len(numerovotos)):
 print("Número de votos del candidato " + str(i + 1) + ": " + str(numerovotos[i]))
 if may < numerovotos[i]:
  may = numerovotos[i]
  candidato = i + 1
 suma+=numerovotos[i]

print("¡FELICIDADES!, el candidato " + str(candidato) + " ganó con una cantidad de votos de " + str(may) + " y un porcentaje de " + str(round((may/suma)*100,2)) + " %")
"""
##------Ejercicio 12 CAIRO Ej
"""
arreglodeprimos = []
numeroprimos = 0
i = 2
esprimo = 1
while(numeroprimos != 30):
 esprimo = 1
 for p in range(2,i):
  if i%p == 0:
   esprimo = 0
 if esprimo == 1:
  arreglodeprimos.append(i)
  numeroprimos+=1
 i+=1
print(arreglodeprimos) 
"""



