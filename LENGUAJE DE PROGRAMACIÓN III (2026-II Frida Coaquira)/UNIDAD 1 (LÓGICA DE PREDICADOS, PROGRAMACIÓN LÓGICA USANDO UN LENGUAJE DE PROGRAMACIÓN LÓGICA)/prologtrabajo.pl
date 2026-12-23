progenitor(pedro,teresa).
progenitor(elena,teresa).
progenitor(elena,maria).
progenitor(teresa,miguel).
progenitor(teresa,raquel).
progenitor(raquel,jorge).
eshombre(pedro).
eshombre(miguel).
eshombre(jorge).
esmujer(teresa).
esmujer(raquel).
esmujer(elena).
esmujer(maria).

descendiente(X,Y) :- progenitor(Y,X).
descendiente(X,Y) :- progenitor(Y,P), descendiente(X,P).

hermano(X,Y) :- eshombre(X), progenitor(P,X), progenitor(P,Y), X\=Y.

hermana(X,Y) :- esmujer(X), progenitor(P,X), progenitor(P,Y), X\=Y.


%CONSULTAS

%?- progenitor(X,raquel).
%X = teresa.

%?- progenitor(teresa,Y).
%Y = miguel ;
%Y = raquel.