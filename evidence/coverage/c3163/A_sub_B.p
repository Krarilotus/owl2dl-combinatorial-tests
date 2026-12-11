% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : ((?[Y2] : (p_r(Y2, X1) & ((Y2 = i_a) | (Y2 = i_b)))) => p_s(X1, i_a)))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(Y4, X3) => p_r(Y4, X3)))).
fof(ax_3, axiom, (![X5, Y6, Y7] : ((p_r(Y6, X5) & p_r(Y7, X5)) => (Y6 = Y7)))).
fof(ax_4, axiom, (![X8, Y9] : (p_r(X8, Y9) => p_r(Y9, X8)))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
