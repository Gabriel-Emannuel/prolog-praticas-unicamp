#!/usr/bin/env swipl

:- initialization(main, main).

% Descubra o número de elementos de uma lista (tamanho).

tamanho([], 0).
tamanho([_|T], N) :- tamanho(T, N1), N is N1 + 1.

main :-
    read(Lista),
    tamanho(Lista, N),
    write(N),
    nl.
