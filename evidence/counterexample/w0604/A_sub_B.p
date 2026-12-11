% Question: A_sub_B
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1] : p_r(X1, X1))).
fof(ax_2, axiom, (![X2, Y3, Z6] : ((named(X2) & named(Y3) & (![Y4] : ~(p_r(X2, Y4) & $false)) & (![Y5] : ~(p_r(Y3, Y5) & $false)) & named(Z6) & $true & $true) => (X2 = Y3)))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
