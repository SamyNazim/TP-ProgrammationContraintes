tri_sel([X],[X]).
tri_sel([X,Y|L1],[Z|L1]):-
    min([X,Y|L1],Z),
    supp_occ1([
