#!/usr/bin/env swipl

:- initialization(main, main).

% Agrupe elementos duplicados consecutivos em sublistas.

tomar_iguais(_, [], [], []).
tomar_iguais(X, [X|T], [X|Grupo], Restante) :-
    tomar_iguais(X, T, Grupo, Restante).
tomar_iguais(X, [Y|T], [], [Y|T]) :- X \= Y.

agrupar([], []).
agrupar([H|T], [[H|Grupo]|Resto]) :-
    tomar_iguais(H, T, Grupo, Restante),
    agrupar(Restante, Resto).

main :-
    read(Lista),
    agrupar(Lista, R),
    write(R),
    nl.
