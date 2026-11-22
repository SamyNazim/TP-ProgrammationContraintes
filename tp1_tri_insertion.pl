tri_insertion([], []).
tri_insertion([X],[X]).

tri_insertion([X,Y|L1],L2):-
    tri_insertion([Y|L1],L3),
    inserer(X,L3,L2).

inserer(X,[],[X]).

inserer(X,[Y|L1],[X,Y|L1]):-
    X =< Y,
    !.

inserer(X,[Y|L1],[Y|L2]):-
    inserer(X,L1,L2).
