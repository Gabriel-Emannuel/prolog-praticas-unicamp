#!/usr/bin/env swipl

:- initialization(main, main).

% Gere todas as combinações de K objetos distintos escolhidos de uma lista.

combinacao(0, _, []).
combinacao(K, [H|T], [H|R]) :- K > 0, K1 is K - 1, combinacao(K1, T, R).
combinacao(K, [_|T], R) :- K > 0, combinacao(K, T, R).

main :-
    read(K),
    read(Lista),
    findall(R, combinacao(K, Lista, R), Resultados),
    write(Resultados),
    nl.
