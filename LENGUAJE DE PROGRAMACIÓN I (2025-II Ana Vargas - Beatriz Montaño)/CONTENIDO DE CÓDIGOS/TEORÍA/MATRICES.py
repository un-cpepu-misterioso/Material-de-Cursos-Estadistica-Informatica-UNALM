matriz = [[1,0,0],[4,1,0],[0,0,1]] ##ASÍ SE DEFINE UNA MATRIZ
matrizNo = [[1,2],[1,4,5],[1]] ##Esto NO es una matriz
print(matriz[0]) ##IMPRIME LA PRIMERA FILA DE LA MATRIZ
print(matriz[1][0])##IMPRIME EL ELEMENTO DE LA SEGUNDA FILA Y PRIMERA COLUMNA
##DE LA MATRIZ
print(matriz[1:]) ##IMPRIME LA SEGUNDA HASTA LA ÚLTIMA FILA
print(matriz[:2]) ##IMPRIME DESDE LA PRIMERA FILA HASTA LA SEGUNDA FILA
print(matriz[:-1]) ##IMPRIME DESDE LA PRIMERA FILA HASTA UNA FILA ANTES DE LA
##ÚLTIMA FILA
print(len(matriz))
print("")

"""
for fil in matriz:##FUNCION QUE IMPRIME CADA ELEMENTO DE LA MATRIZ
 for eleme in fil:
  print(eleme)
print("")

for fil in range(0,len(matriz)):
 for eleme in matriz[fil]:
  print(eleme)
print("")
"""

"""
##------Ejemplo------ Escribe un programa que cuente el número de negativos de la
##matriz M
M = [[-3,4,1],[-5,2,3],[-1,-7,4]]
i = 0
j = 0
contneg = 0
while(i < len(M)):
 j = 0
 while(j < len(M[i])):
  if M[i][j] < 0:
   contneg+=1
  j+=1
 i+=1

print(contneg)
"""

##------Ejemplo------ Escribe los elementos de una matriz ingresado por el usuario
filas = int(input("Ingrese el número de filas para la matriz: "))
columnas = int(input("Ingrese el número de columnas para la matriz: "))
matrizcreada = []
filaallenar = []
i = 0
j = 0
while(i < filas):
 j = 0
 filaallenar = []
 while(j < columnas):
  elemento = float(input("Ingrese el elemento de la fila " + str(i + 1) + " y la columna " + str(j + 1) + " : "))
  filaallenar.append(elemento)
  j+=1
 matrizcreada.append(filaallenar)
 i+=1


print(matrizcreada)


print([0]*6)##IMPRIME UNA LISTA CON 6 ELEMENTOS (CEROS EN ESTE CASO)


##------Ejemplo------ Escribe un programa que halle el menor de todos los elementos
##de la matriz creada en el ejemplo anterior
men = matrizcreada[0][0]
i = 0
j = 0
while(i < filas):
 j = 0
 while(j < columnas):
  if men > matrizcreada[i][j]:   
   men = matrizcreada[i][j]
  j+=1
 i+=1

print("El menor elemento de la matriz es: " + str(men))
