% Question: consistency
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) <=> $true))).
fof(ax_2, axiom, (![X3, Y4, Z5] : ((named(X3) & named(Y4) & ((X3 = i_a) | (X3 = i_b)) & ((Y4 = i_a) | (Y4 = i_b)) & named(Z5) & p_r(Z5, X3) & p_r(Z5, Y4)) => (X3 = Y4)))).
fof(ax_3, axiom, (i_a != i_b)).
