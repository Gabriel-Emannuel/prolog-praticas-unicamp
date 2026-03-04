#!/usr/bin/env swipl

:- initialization(main, main).

% Faça a codificação run-length modificada (copie elementos únicos diretamente para a lista final, sem colocá-los em sublistas).

tomar_iguais(_, [], [], []).
tomar_iguais(X, [X|T], [X|Grupo], Restante) :-
    tomar_iguais(X, T, Grupo, Restante).
tomar_iguais(X, [Y|T], [], [Y|T]) :- X \= Y.

agrupar([], []).
agrupar([H|T], [[H|Grupo]|Resto]) :-
    tomar_iguais(H, T, Grupo, Restante),
    agrupar(Restante, Resto).

codificar_grupo_mod([X], X) :- !.
codificar_grupo_mod(Grupo, [N, X]) :-
    length(Grupo, N),
    Grupo = [X|_].

codificar_mod(Lista, R) :-
    agrupar(Lista, Grupos),
    maplist(codificar_grupo_mod, Grupos, R).

main :-
    read(Lista),
    codificar_mod(Lista, R),
    write(R),
    nl.
