% Question: B_sub_A
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2] : (p_s(Y2, X1) => p_r(X1, Y2)))).
fof(ax_2, axiom, (![X3, X4, Y5] : ((p_r(Y5, X3) & p_r(Y5, X4)) => (X3 = X4)))).
fof(ax_3, axiom, (![X6, Y7, Z12] : ((named(X6) & named(Y7) & (![Y8] : (p_r(X6, Y8) => (?[Y9] : (p_r(Y8, Y9) & $false)))) & (![Y10] : (p_r(Y7, Y10) => (?[Y11] : (p_r(Y10, Y11) & $false)))) & named(Z12) & p_r(Z12, X6) & p_r(Z12, Y7)) => (X6 = Y7)))).
fof(ax_4, axiom, (i_a = i_b)).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
