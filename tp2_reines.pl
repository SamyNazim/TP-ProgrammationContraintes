
:- use_module(library(clpfd)).

% Resolution du probleme des N reines
nreines(N, Reines) :-
    length(Reines, N),
    Reines ins 1..N,
    all_different(Reines),
    contr_diag(1, Reines),
    label(Reines),
    write(Reines).


% Verification des contraintes diagonales
contr_diag(_, []).

contr_diag(I, [XI|Vars]) :-
    Iplus1 is I + 1,
    distribuer(XI, I, Vars, Iplus1),
    contr_diag(Iplus1, Vars).


% Comparaison d'une reine avec les reines suivantes
distribuer(_, _, [], _).

distribuer(XI, I, [XT|Vars], J) :-
    XI - XT #\= I - J,
    XI - XT #\= J - I,
    Jplus1 is J + 1,
    distribuer(XI, I, Vars, Jplus1).
