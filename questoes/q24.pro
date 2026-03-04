#!/usr/bin/env swipl

:- initialization(main, main).

% Decodifique uma lista codificada por run-length.

repetir(_, 0, []).
repetir(X, N, [X|T]) :- N > 0, N1 is N - 1, repetir(X, N1, T).

decodificar([], []).
decodificar([H|T], R) :-
    (is_list(H) ->
        H = [N, X],
        repetir(X, N, Rep)
    ;
        Rep = [H]
    ),
    decodificar(T, R2),
    append(Rep, R2, R).

main :-
    read(Lista),
    decodificar(Lista, R),
    write(R),
    nl.
