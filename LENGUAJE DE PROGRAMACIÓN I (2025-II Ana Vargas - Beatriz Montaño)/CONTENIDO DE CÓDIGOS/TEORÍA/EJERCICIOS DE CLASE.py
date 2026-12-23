##CREAR UN PROGRAMA QUE ALMACENE UNA LISTA ELEMENTOS O VALORES
##DADOS POR EL USUARIO:

lista = []
numero = float(input("Ingrese el número de elementos que desea ingresar: "))
i = 1
while(i <= numero):
 elemento = input("Ingrese el elemento a agregar: ")
 lista+=[elemento]
 i+=1

print(lista)

##CREAR UN PROGRAMA QUE IMPRIMA EL PROMEDIO DE LOS ELEMENTOS DE UNA LISTA

listaej2 = []
i = 1
numero = float(input("Ingrese el número de elementos que desea ingresar: "))
while(i <= numero):
 elemento = float(input("Ingrese el elemento a agregar: "))
 listaej2+=[elemento]
 i+=1
i = 0
suma = 0
while(i <= numero - 1):
 suma+=listaej2[i]
 i+=1

promedio = suma/numero
print("El promedio es: " + str(promedio))


##CREAR UN PROGRAMA QUE IMPRIMA LA VARIANZA DE LOS ELEMENTOS (---TAREA---)
