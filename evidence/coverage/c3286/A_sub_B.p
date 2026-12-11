% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : ((![Y2] : ~(p_r(Y2, X1) & c_A(Y2))) => p_s(X1, i_a)))).
fof(ax_2, axiom, (![X3, Y4] : ~(p_r(Y4, X3) & p_s(Y4, X3)))).
fof(ax_3, axiom, (![X5] : ~(p_r(X5, X5)))).
fof(ax_4, axiom, (![X6, Y7] : (p_s(X6, Y7) => ~(p_s(Y7, X6))))).
fof(ax_5, axiom, (![Y8, Y9] : ((p_s(Y8, i_a) & (?[Y10] : (p_r(Y8, Y10) & c_B(Y10))) & p_s(Y9, i_a) & (?[Y11] : (p_r(Y9, Y11) & c_B(Y11)))) => ((Y8 = Y9))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
