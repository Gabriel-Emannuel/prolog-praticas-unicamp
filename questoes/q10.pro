#!/usr/bin/env swipl

:- initialization(main, main).

% Duplique os elementos de uma lista um número N de vezes.

repetir(_, 0, []).
repetir(X, N, [X|T]) :- N > 0, N1 is N - 1, repetir(X, N1, T).

duplicar_n([], _, []).
duplicar_n([H|T], N, R) :-
    repetir(H, N, Rep),
    duplicar_n(T, N, R2),
    append(Rep, R2, R).

main :-
    read(Lista),
    read(N),
    duplicar_n(Lista, N, R),
    write(R),
    nl.
