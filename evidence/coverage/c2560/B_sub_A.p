% Question: B_sub_A
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) <=> p_s(X1, Y2)))).
fof(ax_2, axiom, (![X3, X4, Y5] : ((p_r(X3, Y5) & p_r(X4, Y5)) => (X3 = X4)))).
fof(ax_3, axiom, (![X6, Y7, Z8] : ((named(X6) & named(Y7) & (p_r(i_a, X6) & ((X6 = i_a) | (X6 = i_b))) & (p_r(i_a, Y7) & ((Y7 = i_a) | (Y7 = i_b))) & named(Z8) & $true & $true) => (X6 = Y7)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
