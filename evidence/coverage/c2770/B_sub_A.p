% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(Y2, X1) <=> p_s(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(Y4, X3) => (?[Y5, Y6] : (p_r(X3, Y5) & (?[Y7] : (p_r(Y7, Y5) & p_r(Y7, i_b))) & p_r(X3, Y6) & (?[Y8] : (p_r(Y8, Y6) & p_r(Y8, i_b))) & (Y5 != Y6)))))).
fof(ax_3, axiom, (![X9, Y10, Y11] : ((p_s(X9, Y10) & p_s(X9, Y11)) => (Y10 = Y11)))).
fof(ax_4, axiom, (i_a = i_b)).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
