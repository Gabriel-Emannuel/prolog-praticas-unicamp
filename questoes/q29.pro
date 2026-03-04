#!/usr/bin/env swipl

:- initialization(main, main).

% Substitua todas as ocorrências de um elemento por outro em uma lista.

substituir(_, _, [], []).
substituir(X, Y, [X|T], [Y|R]) :- !, substituir(X, Y, T, R).
substituir(X, Y, [H|T], [H|R]) :- substituir(X, Y, T, R).

main :-
    read(Velho),
    read(Novo),
    read(Lista),
    substituir(Velho, Novo, Lista, R),
    write(R),
    nl.
