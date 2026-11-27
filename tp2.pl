:- use_module(library(clpfd)).

CSPch3(Vars):-Vars=[X1,X2,X3,X4],
     Vars in 1 .. 8,
     X1 mod 2 #\= 0,
     X2 mod 2 #\= 0,
     X3 mod 2 #\= 0,
     X4 mod 2 #\= 0,
     X1 #< X2,
     X1 #< X3,
     X1 #< X4,
     X2 #< X3,
     X2 #< X4,
     X3 #< X4,
     label(Vars),
     writelen(Vars).
