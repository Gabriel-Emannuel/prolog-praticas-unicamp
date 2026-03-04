#!/usr/bin/env swipl

:- initialization(main, main).

% Gere todas as permutações possíveis dos elementos de uma lista.

selecionar(H, [H|T], T).
selecionar(X, [H|T], [H|R]) :- selecionar(X, T, R).

permutacao([], []).
permutacao(Lista, [H|R]) :-
    selecionar(H, Lista, Resto),
    permutacao(Resto, R).

main :-
    read(Lista),
    findall(R, permutacao(Lista, R), Resultados),
    write(Resultados),
    nl.
