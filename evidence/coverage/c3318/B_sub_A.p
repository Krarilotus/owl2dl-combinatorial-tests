% Question: B_sub_A
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2] : (p_r(Y2, X1) <=> p_s(Y2, X1)))).
fof(ax_2, axiom, (![X3] : ~(p_r(X3, X3)))).
fof(ax_3, axiom, (![X4, Y5] : (p_r(X4, Y5) => p_r(Y5, X4)))).
fof(ax_4, axiom, (![X6, Y7, Z12] : ((named(X6) & named(Y7) & ($true & (![Y8] : ~(p_s(X6, Y8) & (?[Y9] : (p_r(Y8, Y9) & ((Y9 = i_a))))))) & ($true & (![Y10] : ~(p_s(Y7, Y10) & (?[Y11] : (p_r(Y10, Y11) & ((Y11 = i_a))))))) & named(Z12) & p_s(Z12, X6) & p_s(Z12, Y7)) => (X6 = Y7)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
