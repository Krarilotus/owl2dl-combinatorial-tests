% Question: B_sub_A
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1] : p_r(X1, X1))).
fof(ax_2, axiom, (![X2, Y3, Z8] : ((named(X2) & named(Y3) & (![Y4, Y5] : ((p_s(X2, Y4) & $false & p_s(X2, Y5) & $false) => ((Y4 = Y5)))) & (![Y6, Y7] : ((p_s(Y3, Y6) & $false & p_s(Y3, Y7) & $false) => ((Y6 = Y7)))) & named(Z8) & $true & $true) => (X2 = Y3)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
