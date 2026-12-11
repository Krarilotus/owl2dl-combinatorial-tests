% Question: B_sub_A
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1] : p_r(X1, X1))).
fof(ax_2, axiom, (![X2, Y3] : ($false => $false))).
fof(ax_3, axiom, (![X4, Y5, Z10] : ((named(X4) & named(Y5) & (?[Y6] : (p_s(X4, Y6) & (?[Y7] : ($true & c_A(Y7))))) & (?[Y8] : (p_s(Y5, Y8) & (?[Y9] : ($true & c_A(Y9))))) & named(Z10) & p_s(Z10, X4) & p_s(Z10, Y5)) => (X4 = Y5)))).
fof(ax_4, axiom, ~(p_s(i_a, i_b))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
