A = set({"A",True,2,3.4,100}) ##ASÍ SE DEFINE UN CONJUNTO POR COMPRESIÓN
type(A) ##EL TIPO DE ESTRUCTURA DE UN CONJUNTO ES "Set"
B = {4,5,6}
A.union(B) ##UNE LOS CONJUNTOS (Conmutativa), FUNCIONA DE LA MIMSA MANERA: B.union(A)
A.intersection(B) ##INTERSECTA LOS CONJUNTOS (Conmutativa), FUNCIONA DE LA MISMA MANERA: B.intersection(A)
A - B##DIFERENCIA DE CONJUNTOS
A.symmetric_difference(B) ##DIFERENCIA SIMÉTRICA DE CONJUNTOS
#A+B:   ESTO DA ERROR
A.remove("A")##REMUEVE EL ELEMENTO "A" DEL CONJUNTO A
A.remove(100) ##REMUEVE EL ELEMENTO 100 DEL CONJUNTO A
## UN CONJUNTO (Set) ES MUTABLE PERO NO INDEXABLE, ES DECIR, NO PODEMOS DECIR QUE A[0], A[1],.... FUNCIONE



"""
##ACTIVIDAD 1
##1 - C
print((1,2,3)[-0])
##1 - D
print((1,2,3)[-0:0])


##ACTIVIDAD 3
##3 - D
osos = {"Grizzly":"gruñon","Brown":"amigable","Polar":"amigable"}

for oso in osos:
    if osos[oso] == "amigable":
       print("Hola, " + oso + " oso!")
    else:
        print("----")
##3 - B
L1 = [2,3,4] 
L2 = L1 
L2[0] = 24  
print(L1)##IMPRIME LA MODIFICACIÓN L2[0] = 24

##3 - A
x=3 
y=x 
y=y-1 
print(x)

##3 - E
n=100
veces = 0
while n >= 1:
   n //= 2
   veces += 1
print(veces)
"""







