##CADENAS
nombre = "pera"

print(nombre.capitalize())## LLEVA A MAYÚSCULA LA PRIMERA LETRA
print("")
print(nombre.upper())## LLEVA A MAYÚSCULA TODAS LAS LETRAS
print("")
print(nombre.lower())## LLEVA A MINÚSCULA TODAS LAS LETRAS
print("")
print(nombre.count("er")) ##CUENTA CUÁNTAS VECES APARECE "er" EN LA CADENA
print("")
print(nombre + "\n" + "Salto de línea") ##"\n REALIZA UN SALTO DE LÍNEA
print("")
print(nombre + "\t" + "es una fruta") ##\t TABULA EL CARACTER (Cuando presionas Tab)
print("")

##LAS CADENAS SON COMO LISTAS:
print(nombre[0]) ##IMPRIME "p"
print(nombre[1]) ##IMPRIME "e"
print(nombre[2]) ##IMPRIME "r"
print(nombre[-1]) ##CUANDO EMPIEZA DESDE -1 Y LUEGO -2;-3...., IMPRIME
##DESDE EL ULTIMO CARACTER HASTA EL PRIMERO, EN ESTE CASO, IMPRIME "a"
print("")

print(len(nombre))##CUENTA CUÁNTOS CARACTERES POSEE LA CADENA
##\n Y \t SE CUENTAN COMO 1 CARACTER


##>>>>>>>
##------Ejemplo: Hacer un programa donde el usuario ingrese una cadena
##de caracteres e imprima cada caracter de esa cadena independientemente------
print("EJEMPLO 1")
cadena = input("Ingresa una frase: ")
print("Primera forma:")
i = 0
while(i <= (len(cadena) - 1)):
 print(cadena[i])
 i+=1

print("Segunda forma:")
##OTRA FORMA
for i in cadena: ##i VENDRÍA SIENDO CADA LETRA DE LA CADENA
 print(i)


##------Ejemplo: Hacer un programa donde se ingrese una frase y se cuente la
##cantidad de letras "a" o "A" que aparecen en esa frase------
print("EJEMPLO 2")
cadenab = input("Ingresa una frase: ")
contador = 0
for i in cadenab:
 if i.lower() == "a":
  contador+=1

print("La cantidad de letras 'a' en la frase es: " + str(contador))

##------Ejemplo: Hacer un programa que cuente el número de palabras en una frase------
print("EJEMPLO 3")
cadenac = input("Ingrese una frase: ")
i = 0
contadorpalabras = 0
contoespacio = 1
while(i < len(cadenac)):
 if cadenac[i] == " ":
  contoespacio = 1
 if contoespacio == 1 and cadenac[i] !=" ":
  contadorpalabras +=1
  contoespacio = 0
 i+=1

print("La cantidad de palabras en la frase es " + str(contadorpalabras))
#<<<<<<<<<

print("\n\n\n")
      
print(nombre[0:2])##IMPRIME DESDE EL CARACTER 0 HASTA UN CARACTER ANTERIOR AL CARACTER 2, EN ESTE CASO, "pe"
print(nombre[:])##IMPRIME TODO EL CARACTER: "pera"
print(nombre[1:]) ##IMPRIME TODO EL CARACTER DESDE EL CARACTER 1: "era"
print(nombre[:2]) ##IMPRIME TODO EL CARACTER HASTA UN CARACTER ANTERIOR AL CARACTER 2: "pe"
    
##
