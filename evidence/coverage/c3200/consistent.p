% Question: consistency
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2, Z3] : ((p_r(X1, Y2) & p_r(Y2, Z3)) => p_r(X1, Z3)))).
fof(ax_2, axiom, (![X4, Y5, Z6] : ((named(X4) & named(Y5) & (p_r(i_b, X4) & $true) & (p_r(i_b, Y5) & $true) & named(Z6) & p_s(Z6, X4) & p_s(Z6, Y5)) => (X4 = Y5)))).
fof(ax_3, axiom, $false).
