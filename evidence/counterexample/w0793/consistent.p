% Question: consistency
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) => ~(p_r(Y2, X1))))).
fof(ax_2, axiom, (![X3, Y4, Z5] : ((named(X3) & named(Y4) & $true & $true & named(Z5) & $true & $true) => (X3 = Y4)))).
fof(ax_3, axiom, p_r(i_a, i_b)).
