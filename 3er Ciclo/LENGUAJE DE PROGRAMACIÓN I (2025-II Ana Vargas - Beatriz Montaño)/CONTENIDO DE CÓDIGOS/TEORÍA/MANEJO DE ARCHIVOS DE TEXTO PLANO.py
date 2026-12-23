##UN ARCHIVO DE TEXTO PLANO ES UN ARCHIVO QUE SÓLO POSEE TEXTO (Ejm: .txt)
##NUESTRO OBJETIVO ES LEER UN ARCHIVO, MANIPULARLO Y MODIFICARLO EN EL PYTHON, Y GENERAR UN REPORTE QUE SERÍA EL ARCHIVO CON LAS MODIFICACIONES QUE HICIMOS CON PYTHON
##archivo.txt ----> Python -----> reporte.txt
##EL ARCHIVO DE TEXTO PLANO QUE VAMOS A MODIFICAR DEBE ESTAR EN LA MISMA UBICACIÓN DEL DIRECTORIO DE NUESTRA COMPUTADORA QUE EL ARCHIVO DE PYTHON
##MANEJO DE ARCHIVOS DE TEXTO PLANO.py DEBE ESTAR EN LA MISMA UBICACIÓN O CARPETA QUE EL ARCHIVO DE TEXTO PLANO texto1.txt PARA QUE PUEDA FUNCIONAR

fichero = open("texto1.txt", "r") ##LA FUNCIÓN open LEE EL ARCHIVO DE TEXTO PLANO QUE LLAMAMOS
for linea in fichero:##LEE CADA LINEA DEL ARCHIVO DE TEXTO PLANO (Primero imprimirá "Hola mundo" y luego "Saludos", CON UN SALTO DE LÍNEA, es decir, posee "\n" al final)
 print(linea)
fichero.close()##IMPORTANTE CERRAR EL ARCHIVO CADA VEZ QUE LO UTILIZAMOS

print("")

def LeerArchivo(Archivo):##FUNCIÓN QUE ELIMINA EL SALTO DE LINEA
 file = open(Archivo, "r")
 texto = ""
 for lin in file:
  texto = texto + lin
 file.close()
 return texto

print(LeerArchivo("texto1.txt"))


def VerificarArchivo(Archivo): ##VERIFICA SI UN ARCHIVO EXISTE EN LA CARPETA
 try:
  file = open(Archivo, "r")
  return "El archivo existe"
 except IOError:
  return "El archivo no existe"

print(VerificarArchivo("textoNoExiste.txt"))  

import os
print(os.path.exists("texto1.txt"))##OTRA FORMA DE VERIFICAR SI UN ARCHIVO EXISTE EN LA CARPETA (Retorna un booleano)



def ListaArchivo(Archivo): ##FUNCIÓN QUE CREA UNA LISTA
 try:
     file = open("texto1.txt", "r")
     lista = []
     for linea in file:
      if linea[-1] == "\n": ##VERIFICA SI CADA LINEA POSEE AL FINAL EL SALTO DE LÍNEA
       lista.append(linea[:-1]) ##GUARDA LA LÍNEA SIN EL \n QUE ES EL SALTO DE LINEA
      else:
       lista.append(linea) ##SI NO TIENE EL \n AL FINAL, SE GUARDA LA LÍNEA ASÍ NOMÁS
     file.close()
     return lista
 except IOError:
  return "El archivo no existe"

print(ListaArchivo("texto1.txt"))


reporte = open("reporte.txt","w")##ESTO CREA UN ARCHIVO PARA ESCRIBIR SOBRE ÉL
reporte.write("Hola qué tal")##AQUÍ ESCRIBO LO QUE QUIERO PONER EN EL ARCHIVO
reporte.close()

reporte2 = open("texto1.txt","a")##ESTO ABRE UN ARCHIVO PARA ESCRIBIR SOBRE ÉL
reporte2.write("  Texto extra")##AQUÍ ESCRIBO LO QUE QUIERO PONER EN EL ARCHIVO QUE SE ABRIÓ
reporte2.close()

file = open("numeros.txt", "w")
for i in range(1,101):
 file.write(str(i) + "\n")
file.close()





file2 = open("primos.txt", "w")
n_primos = 1
es_primo = 1
i = 2
while(n_primos <=100):
 es_primo = 1
 for j in range(2,i):
  if i%j == 0:
   es_primo = 0

 if es_primo == 1:
  n_primos +=1
  file2.write(str(i) + "\n")
 i+=1
file2.close()



filepalabras = open("texto1.txt", "r")
frecpalabras = 0
for linea in filepalabras:
 espaciado = 1
 for string in linea:
  if espaciado == 1:
   if string != " ":
    espaciado = 0
    frecpalabras+=1
  else:
   if string == " ":
    espaciado = 1

filepalabras.close()
print(frecpalabras)



cad = open('datos.txt','r')
texto=''
for c in cad:
    texto += c
print(texto)
cad.close()

V=[]
filas=0
txt=''
for c in texto:
    if c != '\n' and c != ' ':
        txt += c
    else:
        if txt != '':
            V.append(txt)
            txt = ''
    if c == '\n':
        filas += 1              

print(V)


lista = ["x","y","z","1","2","3","4","5","6","7","8","9","10","11","12"]

matriz = []
filanueva = []

for i in lista[0:4]:
 filanueva = []
 if i == "x":
  contador = 3
  for j in lista[3:]:
   if contador == 3:
    filanueva.append(int(j))
    contador = 0
   contador +=1
  matriz.append(filanueva)

 if i == "y":
  contador = 3
  for j in lista[4:]:
   if contador == 3:
    filanueva.append(int(j))
    contador = 0
   contador +=1
  matriz.append(filanueva)

 if i == "z":
  contador = 3
  for j in lista[5:]:
   if contador == 3:
    filanueva.append(int(j))
    contador = 0
   contador +=1
  matriz.append(filanueva)

print(matriz)
