#!/usr/bin/env swipl

:- initialization(main, main).

% Crie uma lista contendo todos os números inteiros dentro de um intervalo dado.

intervalo(I, J, []) :- I > J.
intervalo(I, J, [I|R]) :- I =< J, I1 is I + 1, intervalo(I1, J, R).

main :-
    read(I),
    read(J),
    intervalo(I, J, R),
    write(R),
    nl.
