#!/usr/bin/env swipl

:- initialization(main, main).

% Dada uma faixa de inteiros (início e fim), construa uma lista com todos os números primos presentes nesse intervalo.

eh_primo(2).
eh_primo(3).
eh_primo(N) :-
    N > 3,
    N mod 2 =\= 0,
    \+ tem_divisor(N, 3).

tem_divisor(N, D) :- N mod D =:= 0.
tem_divisor(N, D) :- D * D < N, D2 is D + 2, tem_divisor(N, D2).

lista_primos(I, J, []) :- I > J.
lista_primos(I, J, [I|R]) :-
    I =< J,
    eh_primo(I), !,
    I1 is I + 1,
    lista_primos(I1, J, R).
lista_primos(I, J, R) :-
    I =< J,
    I1 is I + 1,
    lista_primos(I1, J, R).

main :-
    read(I),
    read(J),
    lista_primos(I, J, R),
    write(R),
    nl.
