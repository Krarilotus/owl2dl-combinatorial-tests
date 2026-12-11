% Question: consistency
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2, Z9] : ((named(X1) & named(Y2) & (![Y3, Y4, Y5] : ((p_r(X1, Y3) & ((Y3 = i_a) | (Y3 = i_b)) & p_r(X1, Y4) & ((Y4 = i_a) | (Y4 = i_b)) & p_r(X1, Y5) & ((Y5 = i_a) | (Y5 = i_b))) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5)))) & (![Y6, Y7, Y8] : ((p_r(Y2, Y6) & ((Y6 = i_a) | (Y6 = i_b)) & p_r(Y2, Y7) & ((Y7 = i_a) | (Y7 = i_b)) & p_r(Y2, Y8) & ((Y8 = i_a) | (Y8 = i_b))) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8)))) & named(Z9) & $true & $true) => (X1 = Y2)))).
fof(ax_2, axiom, (i_a != i_b)).
