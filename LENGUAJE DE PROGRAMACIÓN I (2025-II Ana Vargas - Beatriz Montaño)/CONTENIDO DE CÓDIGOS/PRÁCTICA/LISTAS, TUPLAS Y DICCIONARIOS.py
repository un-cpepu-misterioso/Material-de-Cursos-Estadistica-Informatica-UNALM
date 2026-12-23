nombre = "Salvatore"
print(nombre[1:2:3])##RECORTA EL NOMBRE DESDE EL CARACTER 1 HASTA EL CARACTER 2 SALTANDO DE 3 EN 3 CARACTERES


frutas = ["pera","platano","manzana"]##CREA LISTA
print(frutas[0])


frutas[1] = "naranja" ##CAMBIA EL ELEMENTO DE UNA LISTA
print(frutas)

frutas.append("sandía") ##AGREGA UN ELEMENTO AL FINAL DE LA LISTA

print(frutas)

frutas.insert(2, "Papaya") ##AGREGA UN ELEMENTO EN LA POSICIÓN 2
print(frutas)



frutas[1],frutas[2] = frutas[2],frutas[1] ##INTERCAMBIA POSICIONES DE UNA LISTA (En este caso, los elementos frutas[1] y frutas[2] intercambian posición)
print(frutas)




frutas.pop(1) ##ELIMINA frutas[1] DE LA LISTA
print(frutas)

print(frutas[1:2]) ##IMPRIME LA LISTA "frutas" DESDE LA POSICIÓN 1 HASTA 2
print(frutas[1:6:2]) ##IMPRIME LA LISTA "frutas" DESDE LA POSICIÓN 1 HASTA 6 DE 2 EN 2

frutas[1:2] = ["Fresa","Piña"] ##CAMBIA LOS ELEMENTOS DE LA LISTA "frutas" DE LAS POSICIONES 1 Y 2 POR ESAS FRUTAS
print(frutas)

tupla = ()##ES UNA TUPLA, EN ESTE CASO UNA TUPLA VACÍA
tupla = (1,) ##TUPLA CON 1 ELEMENTO, SI O SI DEBE LLEVAR COMA
tupla = (1,2) ##TUPLA CON 2 ELEMENTOS
tupla = tuple([1,2,3]) ##TRASNFORMA DE LISTA A TUPLA
tupla[0] ##IMPRIME EL ELEMENTO DE LA PRIMERA POSICIÓN DE LA TUPLA
lista = list(tupla) ##CONVIERTE DE TUPLA A LISTA

##tupla[0] = 1 ##¡¡¡ERROR!!!, NO SE PUEDE CAMBIAR UN ELEMENTO DE UNA TUPLA
##ESTO ES DEBIDO A QUE UNA TUPLA ES INMODIFICABLE/INMUTABLE UNA VEZ QUE SE HAYA CREADO

tuplab = 4,5,6 ##ESTO ES OTRA NOTACIÓN PARA CREAR UNA TUPLA

print(tupla + tuplab) ##SUMA DE 2 TUPLAS


tupla_anidada = (("Hola",1),("¿Qué tal?",2),("Bien",3))##TUPLA ANIDADA
##UNA TUPLA CUYOS ELEMENTOS SON OTRAS TUPLAS
print(tupla_anidada)

lista_en_tupla = ([1,4,5],["3",2]) ##UNA TUPLA CUYOS ELEMENTOS SON LISTAS
print(lista_en_tupla)

tupla_en_lista = [(1,4,5),("3",2)] ##UNA LISTA CUYOS ELEMENTOS SON TUPLAS
print(tupla_en_lista)

##------Ejemplo------ VER QUÉ ELEMENTO IMPRIME CADA CÓDIGO
ListaEjemplo = [1,4,7,10,13,16,19,22]
print(ListaEjemplo[0])
print(ListaEjemplo[-1])
print(ListaEjemplo[-5])
print(ListaEjemplo[4])



##------Ejemplo------ VER EN LA TUPLA DE EJEMPLO, CUÁNTOS ELEMENTOS DE LA TUPLA NO SON 3
TuplaTres = (1,2,3,3,4,5,2,3,4,5,6,7,8,2,3,1,11,12)
TuplaSinTres = tuple(i for i in TuplaTres if i !=3)
print(TuplaSinTres)

##------Ejemplo------ IMPRIMIR CADA ELEMENTO DE LA TUPLA DE EJEMPLO
TuplaNombres = ("Carlos", "Juan", "Pedro")

for i in TuplaNombres:
 print(i)


##------Ejemplo------
Codigos = ("Hola","Adiós","Alo")

for i in range(len(Codigos)):
 codigo = Codigos[i]
 print("Índice",i,"Código",Codigos)


##------Ejemplo------
Cursos = ("Herramientas de Gestión", "Administración", "Marketing", "Investigación de Mercados", "Procesos")

for i in range(len(Cursos)):
 print("El índice del curso es " + str(i) + " y ese curso se llama: '" + Cursos[i] + "'.")

TuplaConEdades = (1,2,13,41,56,21,43)

for indice,edad in enumerate(TuplaConEdades): ## "indice" ES LA POSICIÓN DEL ELEMENTO Y "edad" EL VALOR DE ESE ELEMENTO, enumerate() LOGRA REALIZAR ESTO
 if edad > 30:
  print(edad)

TuplaConNombres = ["Fabricio","Jerson","Wellington","Deybi", "Andy","Mauricio", "Abel"]
ListaTupla = []
for indice,edad in enumerate(TuplaConEdades):
 ListaTupla.insert(indice,(edad,TuplaConNombres[indice]))

print(ListaTupla)





print("\n\n")


###...................DICCIONARIOS...................###
diccionario = {"Nombre": "Juanita", "Edad": 38}##SE PONE EN CORCHETES
print(diccionario) ##IMPRIME TODO EL DICCIONARIO
print(diccionario["Nombre"]) ##IMPRIME EL NOMBRE DE LA PERSONA
diccionario["Ciudad"] = "Madrid"##AGREGA O MODIFICA UN DATO MÁS EN EL DICCIONARIO, EN ESTE CASO AGREGA
diccionario["Nombre"] = "María" ##AQUÍ MODIFICA, EN ESTE CASO EL NOMBRE
print(diccionario)


for clave in diccionario:
 print(clave + " : " + str(diccionario[clave]))
