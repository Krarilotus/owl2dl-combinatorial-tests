% Question: B_sub_A
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2, Z5] : ((named(X1) & named(Y2) & (![Y3] : ~(p_s(X1, Y3) & $false)) & (![Y4] : ~(p_s(Y2, Y4) & $false)) & named(Z5) & $true & $true) => (X1 = Y2)))).
fof(ax_2, axiom, p_r(i_a, i_a)).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
