% Question: consistency
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2, Z3] : ((named(X1) & named(Y2) & ((X1 = i_a) | (X1 = i_b)) & ((Y2 = i_a) | (Y2 = i_b)) & named(Z3) & $true & $true) => (X1 = Y2)))).
fof(ax_2, axiom, p_r(i_a, i_a)).
fof(ax_3, axiom, ~(p_r(i_b, i_b))).
