% Question: consistency
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1] : ~(p_r(X1, X1)))).
fof(ax_2, axiom, (![X2, Y3, Z4] : ((named(X2) & named(Y3) & ((X2 = i_a) | (X2 = i_b)) & ((Y3 = i_a) | (Y3 = i_b)) & named(Z4) & $true & $true) => (X2 = Y3)))).
fof(ax_3, axiom, p_r(i_a, i_b)).
