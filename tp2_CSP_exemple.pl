:- use_module(library(clpfd)).

csptch3(Vars) :-
    Vars = [X1, X2, X3, X4],

    Vars ins 1..8,

    X1 mod 2 #\= 0,
    X2 mod 2 #\= 0,
    X3 mod 2 #\= 0,
    X4 mod 2 #\= 0,

    X1 #< X2,
    X2 #< X3,
    X3 #< X4,

    label(Vars),
    write(Vars).
