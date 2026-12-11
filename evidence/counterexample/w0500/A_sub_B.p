% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) => ((?[Y3, Y4] : (p_r(Y2, Y3) & p_r(Y3, Y3) & p_r(Y2, Y4) & p_r(Y4, Y4) & (Y3 != Y4))) & (![Y5, Y6, Y7] : ((p_r(Y2, Y5) & p_r(Y5, Y5) & p_r(Y2, Y6) & p_r(Y6, Y6) & p_r(Y2, Y7) & p_r(Y7, Y7)) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7)))))))).
fof(ax_2, axiom, (![X8] : p_r(X8, X8))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
