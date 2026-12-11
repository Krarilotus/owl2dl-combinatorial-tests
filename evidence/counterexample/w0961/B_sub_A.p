% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : p_r(X1, X1))).
fof(ax_2, axiom, ((?[Y2, Y3] : (p_r(Y2, i_a) & p_r(Y2, Y2) & p_r(Y3, i_a) & p_r(Y3, Y3) & (Y2 != Y3))) & (![Y4, Y5, Y6] : ((p_r(Y4, i_a) & p_r(Y4, Y4) & p_r(Y5, i_a) & p_r(Y5, Y5) & p_r(Y6, i_a) & p_r(Y6, Y6)) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6)))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
