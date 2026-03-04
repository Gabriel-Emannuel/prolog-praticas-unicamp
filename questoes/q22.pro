#!/usr/bin/env swipl

:- initialization(main, main).

% Faça a codificação run-length de uma lista (agrupe e conte duplicatas consecutivas).

tomar_iguais(_, [], [], []).
tomar_iguais(X, [X|T], [X|Grupo], Restante) :-
    tomar_iguais(X, T, Grupo, Restante).
tomar_iguais(X, [Y|T], [], [Y|T]) :- X \= Y.

agrupar([], []).
agrupar([H|T], [[H|Grupo]|Resto]) :-
    tomar_iguais(H, T, Grupo, Restante),
    agrupar(Restante, Resto).

codificar_grupo(Grupo, [N, X]) :-
    length(Grupo, N),
    Grupo = [X|_].

codificar(Lista, R) :-
    agrupar(Lista, Grupos),
    maplist(codificar_grupo, Grupos, R).

main :-
    read(Lista),
    codificar(Lista, R),
    write(R),
    nl.
