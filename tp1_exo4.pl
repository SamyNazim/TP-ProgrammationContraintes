garder_occ1([], []).

garder_occ1([X|L1], [X|L2]):-
    !,
    supp_toutes(X, L1, L3),
    garder_occ1(L3, L2).

supp_toutes(_, [], []).

supp_toutes(X, [X|L1], L2):-
    !,
    supp_toutes(X, L1, L2).

supp_toutes(X, [Y|L1], [Y|L2]):-
    supp_toutes(X, L1, L2).
