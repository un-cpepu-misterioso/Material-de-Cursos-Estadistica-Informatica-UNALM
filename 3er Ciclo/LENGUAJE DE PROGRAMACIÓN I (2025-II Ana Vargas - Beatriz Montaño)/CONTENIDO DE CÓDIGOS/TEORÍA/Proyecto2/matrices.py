def cuadrada(matriz):
 i = len(matriz)
 j = len(matriz[0])
 if i == j:
  return True
 else:
  return False


def Traza(matriz):
 i = len(matriz)
 j = len(matriz[0])
 if i == j:
  traza = 0
  for elem in range(i):
   traza+= matriz[elem][elem]
  return traza
 else:
  return None

def Traspone(matriz):
 NuevaMatriz = []
 FilasAgregar = []
 filas = len(matriz)
 columnas = len(matriz[0])
 i = 0
 j = 0
 while(j < columnas):
  i = 0
  FilasAgregar = []
  while(i < filas):
   FilasAgregar.append(matriz[i][j])
   i+=1
  NuevaMatriz.append(FilasAgregar)
  j+=1
 return NuevaMatriz

def multiplicacion(matrizA,matrizB):
 filasA = len(matrizA)
 columnasA = len(matrizA[0])
 filasB = len(matrizB)
 columnasB = len(matrizB[0])
 if columnasA == filasB:
  FilaAgregar = []
  suma = 0
  NuevaMatriz = []
  i = 0
  j = 0
  while(i < filasA):
   j = 0
   FilaAgregar = []
   while(j < columnasB):
    sumando = 0
    suma = 0
    while(sumando < filasA):
     suma+=matrizA[i][sumando]*matrizB[sumando][j]
     sumando+=1
    FilaAgregar.append(suma)
    j+=1
   NuevaMatriz.append(FilaAgregar)
   i+=1
  return NuevaMatriz
 else:
  return None

def suma(matrizA,matrizB):
 filasA = len(matrizA)
 columnasA = len(matrizA[0])
 filasB = len(matrizB)
 columnasB = len(matrizB[0])
 if filasA == filasB and columnasA == columnasB:
  i = 0
  j = 0
  NuevaMatriz = []
  FilaAgregar = []
  while(i < filasA):
   j = 0
   FilaAgregar = []
   while(j < columnasA):
    FilaAgregar.append(matrizA[i][j] + matrizB[i][j])
    j+=1
   NuevaMatriz.append(FilaAgregar)
   i+=1
  return NuevaMatriz
 else:
  return None

print(multiplicacion([[3,4],[5,2]],[[1,2,3],[4,5,-1]]))

