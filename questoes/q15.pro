#!/usr/bin/env swipl

:- initialization(main, main).

% Insira um elemento em uma determinada posição de uma lista.

inserir_em(Elem, Lista, 1, [Elem|Lista]).
inserir_em(Elem, [], _, [Elem]).
inserir_em(Elem, [H|T], K, [H|R]) :- K > 1, K1 is K - 1, inserir_em(Elem, T, K1, R).

main :-
    read(Elem),
    read(Lista),
    read(K),
    inserir_em(Elem, Lista, K, R),
    write(R),
    nl.
