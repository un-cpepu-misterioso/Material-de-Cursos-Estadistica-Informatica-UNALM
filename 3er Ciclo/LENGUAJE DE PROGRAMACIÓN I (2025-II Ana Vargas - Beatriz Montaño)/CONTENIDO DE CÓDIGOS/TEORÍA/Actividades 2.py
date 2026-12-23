numero = float(input("Ingrese un número: "))
i = 1
div = 2
comp = 0
prim = 0

while(i <= numero):
 div = 2
 comp = 0
 while(div <= (i - 1)):
  if round(i/div) - i/div == 0:
   comp = 1
   break
  div +=1
 if comp == 0 and i != 1:
  prim+=1
  print(i)
 i+=1
print("La cantidad de números primos desde 0 hasta " + str(int(numero)) +  " es: " + str(prim))




from math import sqrt
print("Vamos a encontrar las soluciones de la ecuacion ax² + bx + c = 0")
a = float(input("Ingresa el valor de a: "))
b = float(input("Ingresa el valor de b: "))
c = float(input("Ingresa el valor de c: "))

if (b**2 -4*a*c) >= 0:
 if a != 0:
  x_1 = (-b + sqrt(b**2 - 4*a*c))/(2*a)
  x_2 = (-b - sqrt(b**2 - 4*a*c))/(2*a)
  if x_1 != x_2:
   print("Las soluciones de la ecuación son: " + str(round(x_1,2)) + " y " + str(round(x_2,2)))
  else:
   print("La solución de esta ecuacion es: " + str(round(x_1,2)))
 elif b != 0:
  x_1 = -(c/b)
  print("La solución de está ecuación es: " + str(round(x_1,2)))
 elif c == 0:
  print("La ecuación posee infinitas soluciones.")
 else:
  print("La ecuacion no posee solución alguna.")
else:
 print("No existen soluciones en los reales.")






