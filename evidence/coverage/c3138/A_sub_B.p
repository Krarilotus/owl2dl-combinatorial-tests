% Question: A_sub_B
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2] : (p_s(Y2, X1) => p_r(X1, Y2)))).
fof(ax_2, axiom, (![X3, Y4, Y5] : ((p_s(X3, Y4) & p_s(X3, Y5)) => (Y4 = Y5)))).
fof(ax_3, axiom, (![X6, X7, Y8] : ((p_s(Y8, X6) & p_s(Y8, X7)) => (X6 = X7)))).
fof(ax_4, axiom, (![X9, Y10, Z15] : ((named(X9) & named(Y10) & (![Y11] : (p_s(X9, Y11) => (?[Y12] : (p_r(Y12, Y11) & $false)))) & (![Y13] : (p_s(Y10, Y13) => (?[Y14] : (p_r(Y14, Y13) & $false)))) & named(Z15) & p_s(Z15, X9) & p_s(Z15, Y10)) => (X9 = Y10)))).
fof(ax_5, axiom, (![Y16] : ~(p_s(i_b, Y16) & (?[Y17] : (p_r(Y17, Y16) & p_s(i_a, Y17)))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
