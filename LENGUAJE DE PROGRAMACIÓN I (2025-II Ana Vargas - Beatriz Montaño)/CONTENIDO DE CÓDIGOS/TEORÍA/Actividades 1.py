##PROBLEMA 1

"""
def Comprobacion(Cadena):
    try:
       float(Cadena) 
       return True 
    except ValueError:
       return False
print("-----------------------------PROBLEMA 1-----------------------------")
Activ = 0
Tasa = 0
while(Activ == 0):
 Años = input("Ingresa el número de años: ")
 Tasa = input("Ingresa la cantidad de interés: ")
 Capital = input("Ingresa la cantidad de capital: ")
 if Comprobacion(Años) == True and Comprobacion(Tasa) == True and Comprobacion(Capital) == True:
   Años = float(Años)
   Tasa = float(Tasa)
   Capital = float(Capital)
   if Años > 0 and Tasa > 0 and Capital > 0:
       Activ = 1
   else:
     print("ERROR: Por favor, ingresa los datos correctamente.")  
 else:
   print("ERROR: Por favor, ingresa los datos correctamente.")


Tasa = Capital*((1 + (Tasa)/100)**Años); print("El capital convertido es: " + str(Tasa))






##PROBLEMA 5
print("-----------------------------PROBLEMA 5-----------------------------")

Activ = 0
while(Activ == 0):
 numero = input("Inserte el número: ")
 if Comprobacion(numero) == True:
     Activ = 1
 else:
     print("ERROR: Por favor, ingresa los datos correctamente.")

if float(numero) < 0:
    print("El número es negativo")

##PROBLEMA 7
print("-----------------------------PROBLEMA 7-----------------------------")

Activ = 0
while(Activ == 0):
 numero = input("Inserte un número par: ")
 if Comprobacion(numero) == True:
   numero = float(numero)
   if numero%2 ==0:
    Activ = 1
   else:
    print("ERROR: Por favor, ingrese un número par.")
 else:
  print("ERROR: Por favor, ingresa los datos correctamente.")

if round(numero/4) != numero/4:
 print(str(numero) + " es el doble de " + str(numero/2))


 ##PROBLEMA 6
print("-----------------------------PROBLEMA 6-----------------------------")

Edad1 = 0
Edad2 = 0

if Edad1 > Edad2:
    print("LA PRIMERA PERSONA ES EL MAYOR")
else:
    if Edad1 < Edad2:
        print("LA SEGUNDA PERSONA ES EL MAYOR")
    else:
        print("LAS EDADES SON IGUALES")


##PROBLEMA 11 (Actividades: Primeros pasos en Python)
print("-----------------------------PROBLEMA 11-----------------------------")
Activ = 0
while(Activ == 0):
 Temperatura = input("Ingrese la temperatura: ")
 if Comprobacion(Temperatura) == True:
  Temperatura = float(Temperatura)
  Activ = 1
 else:
  print("ERROR: Por favor, ingresa los datos correctamente.")

Activ = 0
while(Activ == 0):
 Escala = input("Ingrese la escala (C: Celsius y F: Fahrenheit) de la temperatura ingresada: ")
 if Escala == "C" or Escala == "F":
     Activ = 1
 else:
  print("ERROR: Por favor, ingrese la escala correctamente.")    

if Escala == "C":
    Fahrenheit = (9/5)*Temperatura + 32
    print("La temperatura en Celsius es: " + str(Temperatura) + " y en grados Fahrenheit es: " + str(Fahrenheit))
else:
    Celsius = (Temperatura - 32)*(5/9)
    print("La temperatura en Fahrenheit es: " + str(Temperatura) + " y en grados Celsius es: " + str(Celsius))



##PROBLEMA 2.2 (Cairo)
print("-----------------------------PROBLEMA 2.2-----------------------------")
Sueldo = input("El sueldo obtenido es: ")
Sueldo = float(Sueldo)
if Sueldo < 1000:
    Sueldo*=1.15
    print("El nuevo sueldo es: " + str(Sueldo))
"""
