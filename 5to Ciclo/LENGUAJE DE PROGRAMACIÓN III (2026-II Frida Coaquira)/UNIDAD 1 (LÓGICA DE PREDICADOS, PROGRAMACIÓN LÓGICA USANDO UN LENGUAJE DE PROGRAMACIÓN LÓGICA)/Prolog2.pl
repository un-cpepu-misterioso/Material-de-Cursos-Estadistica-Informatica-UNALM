% Manejo de Listas:
%------------------

% Toda lista está compuesta de dos elementos: Cabeza y Cuerpo
% Se pueden generar listas dentro de otras listas siguiendo el mismo patrón de Cabeza y cuerpo.
% Podemos juntar listar, eliminar algún elemento particular de la lista.
%

% Ejemplos básicos:
%-------------------
listar(L):- Cabeza=a, Cola=[b,7,9], L=[Cabeza|Cola]. % unir cabeza seguido de cola
listar(L):- Cabeza=a, Cola=[b,c,[1,3,5],7,9], L=[0,Cabeza|Cola]. % podemos seguir sumando elementos

% Se tiene una lista y se desea conocer los elementos de esta.
%-------------------------------------------------------------
damecabeza([C|L],C). % Me de cabeza de la lista
damecola([C|L],L).  % Me de cola de la lista, como si se eliminara el primer elemento de la lista

damerestante([E1,E2|L],L).

esamigo(juan,raul). % 1
esamigo(raul,mario).
esamigo(juan,mario). % 2

esamigo(juan,[raul,mario]). % unimos 1 y 2 como una lista
esamigo(raul,[mario,rosa,diana]). % sumar elementos en lista

mejoramigo(M,A):- esamigo(M,A), !. % quien es el mejor amigo. corte !, no más mejor amigo

progenitor(juan,raul).
progenitor(raul,mario).
progenitor(juan,mario).
primerHijo(P,Hijo):- progenitor(P,Hijo),!. % quien es el primer hijo. corte !, no más mejor hijo.


anio(semestre1,[enero,febrero,marzo,abril,mayo,junio]).
anio(semestre2,[julio,agosto,setiembre,octubre,noviembre,diciembre]).

%regla:
contiene(Semestre,Mes):- anio(Semestre,Meses), buscar(Mes,Meses).
buscar(Mes,[]) :-!, fail.
buscar(Mes,[Mes|L]):-!, true.
buscar(Mes,[C|L]):- buscar(Mes,L).
