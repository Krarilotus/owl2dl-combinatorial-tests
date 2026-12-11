% Question: A_sub_B
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) <=> $false))).
fof(ax_2, axiom, (![X3, Y4, Z5] : ((p_r(X3, Y4) & p_r(Y4, Z5)) => p_r(X3, Z5)))).
fof(ax_3, axiom, (![X6, Y7, Z8] : ((named(X6) & named(Y7) & (p_s(X6, i_a) | ((X6 = i_a) | (X6 = i_b))) & (p_s(Y7, i_a) | ((Y7 = i_a) | (Y7 = i_b))) & named(Z8) & $true & $true) => (X6 = Y7)))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
