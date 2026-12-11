% Question: A_sub_B
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2, Y3] : ((p_r(X1, Y2) & p_r(X1, Y3)) => (Y2 = Y3)))).
fof(ax_2, axiom, (![X4, X5, Y6] : ((p_s(Y6, X4) & p_s(Y6, X5)) => (X4 = X5)))).
fof(ax_3, axiom, (![X7] : p_r(X7, X7))).
fof(ax_4, axiom, (![X8, Y9, Z12] : ((named(X8) & named(Y9) & (~((![Y10] : (p_s(Y10, X8) => $true)))) & (~((![Y11] : (p_s(Y11, Y9) => $true)))) & named(Z12) & p_s(X8, Z12) & p_s(Y9, Z12)) => (X8 = Y9)))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
