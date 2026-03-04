#!/usr/bin/env swipl

:- initialization(main, main).

% Determine o Máximo Divisor Comum (MDC) de dois números inteiros positivos.

mdc(X, 0, X) :- X > 0.
mdc(X, Y, R) :- Y > 0, R1 is X mod Y, mdc(Y, R1, R).

main :-
    read(X),
    read(Y),
    mdc(X, Y, R),
    write(R),
    nl.
