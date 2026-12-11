% Question: B_sub_A
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) <=> $true))).
fof(ax_2, axiom, (![X3] : p_s(X3, X3))).
fof(ax_3, axiom, (![X4, Y5, Z6] : ((named(X4) & named(Y5) & $true & $true & named(Z6) & p_r(X4, Z6) & p_r(Y5, Z6)) => (X4 = Y5)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
