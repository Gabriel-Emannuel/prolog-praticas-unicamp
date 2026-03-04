#!/usr/bin/env swipl

:- initialization(main, main).

% Determine se um número inteiro positivo dado é primo.

eh_primo(2).
eh_primo(3).
eh_primo(N) :-
    N > 3,
    N mod 2 =\= 0,
    \+ tem_divisor(N, 3).

tem_divisor(N, D) :- N mod D =:= 0.
tem_divisor(N, D) :- D * D < N, D2 is D + 2, tem_divisor(N, D2).

main :-
    read(N),
    (eh_primo(N) -> write(true) ; write(false)),
    nl.
