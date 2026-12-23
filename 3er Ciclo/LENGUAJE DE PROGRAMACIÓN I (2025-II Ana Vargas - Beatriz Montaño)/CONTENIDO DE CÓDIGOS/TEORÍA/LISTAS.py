lista = []##UNA LISTA SE ESCRIBE EN CORCHETES (En este caso, esto es una lista vacía)
lista = [1,"Hola",True,23.45]
print(lista[0])##IMPRIME EL PRIMERO ELEMENTO
print(lista[-1])##IMPRIME EL ÚLTIMO ELEMENTO
print(lista[1:3])##IMPRIME DESDE EL ELEMENTO 1 HASTA 2
print(lista[1:])##IMRPIME DESDE EL ELEMENTO 1 HASTA EL RESTO
print(lista[:3])##IMPRIME TODO HASTA EL ELEMENTO 2
lista.append("Saludos")##AGREGA UN ELEMENTO AL FINAL DE LA LISTA
del(lista[0])##ELIMINA EL PRIMER ELEMENTO
##EL ID DE UNA LISTA NUNCA CAMBIA, POR ESO ES MUTABLE
lista1 = [1,3,4]
lista2 = [3,4,5]
print(id(lista1))
print(id(lista2))
lista1[1] = 1
print(id(lista1))
lista2 = lista1.copy()
print(id(lista2))
lista1 is lista2 ##VERIFICA SI SUS ID SON LO MISMO, BOTA UN BOOLEANO
print(id(lista1 + lista2))
lista1 = lista1 + ["Alo"] ##ESTO CAMBIA EL ID
id(lista1)

"""
i = 1
p = 1
suma = 0
n = 10000
while(i <= n):
 p = 1
 suma = 0
 while(p <= i):
  if i%p == 0 and i !=p:
   suma +=p
  p+=1
 if suma == i:
  print(i)
 i+=1
"""

lista = [2,2,2]
sumamed = 0
suma = 0
for i in lista:
 sumamed+=i
 suma+=i**2

VARIANCIA = (suma - len(lista)*((sumamed/len(lista))**2))/(len(lista) - 1)
print(round(VARIANCIA**0.5,3))
