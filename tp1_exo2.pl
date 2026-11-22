homme(ali).
homme(hacene).
homme(mohamed).
homme(said).
homme(samir).

femme(djamila).
femme(fatma).
femme(houria).
femme(linda).

pere(mohamed,samir).
pere(samir,lilia).
pere(samir,sair).
pere(said,hacene).
pere(said,linda).
pere(hakim,ali).

mere(famta,samir).
mere(houria,lilia).
mere(houria,said).
mere(lilia,ali).
mere(djamila,hacene).
mere(djamila,linda).

parent(X,Y):-
    pere(X,Y).

parent(X,Y):-
    mere(X,Y).

fils(X,Y):-
    homme(X),
    parent(Y,X).

fille(X,Y):-
    femme(X),
    parent(Y,X).

enfant(X,Y):-
    parent(Y,X).

grand_pere(X,Y):-
    pere(X,Z).
    parent(Z,Y).

grand_mere(X,Y):-
    mere(X,Z),
    parent(Z,Y).


frere(X,Y):-
    X \= Y,
    homme(X),
    pere(Z,X),
    pere(Z,Y),
    mere(T,X),
    mere(T,Y).

soeur(X,Y):-
    X \= Y,
    femme(X)
    pere(Z,X),
    pere(Z,Y),
    mere(T,X),
    mere(T,Y).

frere_ou_soeur(X,Y):-
    frere(X,Y).
frere_ou_soeur(X,Y):-
    soeur(X,Y).

tante(X,Y):-
    soeur(X,Z),
    parent(Z,Y).

grand_parent(X,Y):-
    grand_pere(X,Y).
grand_parent(X,Y):-
    grand_mere(X,Y).

cousin_cousine(X,Y):-
    parent(P,X),
    parent(Q,Y),
    frere_ou_soeur(P,Q),
    X \= Y.
