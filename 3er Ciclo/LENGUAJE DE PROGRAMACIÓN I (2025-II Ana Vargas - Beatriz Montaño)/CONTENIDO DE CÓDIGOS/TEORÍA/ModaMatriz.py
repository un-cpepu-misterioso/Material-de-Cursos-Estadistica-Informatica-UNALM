def modamatriz(matriz,valor):
 i = 0
 j = 0
 frecuencia = 0
 while(i < len(matriz)):
  j = 0
  while(j < len(matriz[0])):
   if matriz[i][j] == valor:
    frecuencia+=1
   j+=1
  i+=1
 return frecuencia


matriz = [[1,1,2],[2,5,5],[6,6,7],[8,8,8]]
filas = len(matriz)
columnas = len(matriz[0])

diccionario = {}

i1 = 0
j1 = 0
while(i1 < filas):
 j1 = 0
 while(j1 < columnas):
  frecuencia = modamatriz(matriz,matriz[i1][j1])
  diccionario[matriz[i1][j1]] = frecuencia
  j1+=1
 i1+=1


mayor = -1
moda = []
comprobante = 1
for valor,frecuencia in diccionario.items():
 if mayor < frecuencia:
  moda = [valor]
  mayor = frecuencia
 elif mayor == frecuencia: ##UNA MODA MÁS
  moda.append(valor)
  comprobante +=1

if comprobante != len(diccionario.values()):    
 for i in moda:
  print(i)
else:
 print("No existe la moda en este conjunto de datos.")

