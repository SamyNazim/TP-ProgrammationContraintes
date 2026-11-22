fusion([], L, L).
fusion(L, [], L).

fusion([X|L1], [Y|L2], [X|L3]):-
    X =< Y,
    !,
    fusion(L1, [Y|L2], L3).

fusion([X|L1], [Y|L2], [Y|L3]):-
    X > Y,
    fusion([X|L1], L2, L3).


tri_fusion([], []).
tri_fusion([X], [X]).

tri_fusion([X,Y|L1], L2):-
    length([X,Y|L1], K1),
    M is K1 // 2,
    length(L3, M),
    append(L3, L4, [X,Y|L1]),
    tri_fusion(L3, L5),
    tri_fusion(L4, L6),
    fusion(L5, L6, L2).
