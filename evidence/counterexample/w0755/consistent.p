% Question: consistency
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2, Z7] : ((named(X1) & named(Y2) & (![Y3, Y4] : ((p_r(X1, Y3) & ((Y3 = i_a)) & p_r(X1, Y4) & ((Y4 = i_a))) => ((Y3 = Y4)))) & (![Y5, Y6] : ((p_r(Y2, Y5) & ((Y5 = i_a)) & p_r(Y2, Y6) & ((Y6 = i_a))) => ((Y5 = Y6)))) & named(Z7) & $true & $true) => (X1 = Y2)))).
fof(ax_2, axiom, (i_a != i_b)).
