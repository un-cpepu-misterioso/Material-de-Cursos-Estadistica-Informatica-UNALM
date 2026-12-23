def potencia(numero, potenciak): ##UNA FUNCIÓN RECURSIVA ES AQUEL FUNCIÓN QUE SE LLAMA A SÍ MISMA DENTRO DE ELLA
 if potenciak == 0:
  return 1
 else:
  return numero*potencia(numero,potenciak - 1)

##print(potencia(2,3))


def factorial(numero): ##FUNCIÓN CON ALGO ITERABLE ADENTRO
 numeronuevo = 1
 if numero == 0 or numero == 1:
  return 1
 else:
  for i in range(1,numero + 1):
   numeronuevo*=i
  return numeronuevo


##print(factorial(int(float(input("Ingrese un número: ")))))

def potencia2(numero,potenciak):
 numeronuevo = numero
 if type(potenciak) == int: 
  for i in range(1,potenciak):
   numeronuevo*=numero
  return numeronuevo
 else:
  print("Por favor, ingrese un número entero.")

##print(potencia2(-2,3))



def potenciaespecial(numero,exponente):
 exponenteausar = abs(exponente)
 if exponente == 0:
  return 1
 elif exponente > 0:
  return numero*potenciaespecial(numero,exponenteausar - 1)
 else:
  return 1/(numero*potenciaespecial(numero,exponenteausar - 1))

print(potenciaespecial(2,3))

def fibonnaci(termino):
 if termino == 1 or termino == 2:
  return 1
 else:
  i = 2
  n1 = 1
  n2 = 1
  suma = 0
  while(i < termino):
   suma = n1 + n2
   n2 = n1
   n1 = suma
   i+=1
  return suma
