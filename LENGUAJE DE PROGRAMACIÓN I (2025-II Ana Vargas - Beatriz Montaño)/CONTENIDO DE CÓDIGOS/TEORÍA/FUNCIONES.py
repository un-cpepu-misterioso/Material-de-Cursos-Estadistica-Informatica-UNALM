def funcion(argumento): ##ASI SE DEFINE UNA FUNCIÓN (NO NECESARIAMENTE DEBE TENER ARGUMENTOS)
 y = argumento**2 ##SE DEBEN DEFINIR VARIABLES NUEVAS EN LA FUNCION, ES UNA VARIABLE LOCAL PARA LA FUNCIÓN, NO PARA TODO EL CÓDIGO, ES DECIR, NO ES GLOBAL
 return y ##RETORNA EL VALOR DE LA VARIABLE INGRESADA (NO ES NECESARIO PONERLO)

def cubico(argumento):
 y = argumento**3
 return y

def cubico2(argumento):
 y = argumento*funcion(argumento) ##UTILIZAMOS UNA FUNCIÓN DENTRO DE OTRA FUNCIÓN
 return y

def prueba(x = 2,y = 1):##SE PUEDEN DEFINIR PREDETERMINADAMENTE LOS ARGUMENTOS, EN CASO EL USUARIO NO LOS INGRESÓ
 return 5.4*x-1.8*y**0.3

def numero(num):## PUEDEN HABER MÁS DE 1 RETURN EN UNA FUNCIÓN, NO PUEDEN EJECUTARSE EN PARALELO (A LA VEZ)
 if num > 0:
  return "Positivo"
 elif num < 0:
  return "Negativo"
 else:
  return "Cero"

def esta_aprobado(nota): ##AL EJECUTARSE UN RETURN, EL RESTO DE CÓDIGO YA NO SE EJECUTA
    if nota < 10.5:
        return False
    print("APROBADO")
    return True


def esta_aprobado2(nota): ##AL EJECUTARSE UN RETURN, EL RESTO DE CÓDIGO YA NO SE EJECUTA
    return nota >=10.5 ##RETURNA EL VALOR BOOLEANO DE nota >=10.5


print(esta_aprobado(10))

print(esta_aprobado(10.5))

print(esta_aprobado2(10.5))

print(esta_aprobado2(10))

print(numero(6))

print(numero(-12))

print(numero(0))

print(funcion(2))

print(funcion(funcion(2)))##COMPOSICIÓN DE FUNCIONES

print(cubico(funcion(2))) ##OTRA COMPOSICIÓN DE FUNCIONES

print(cubico2(2))













