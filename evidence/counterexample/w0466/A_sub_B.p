% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) => (![Y3, Y4, Y5] : ((p_r(X1, Y3) & p_r(Y3, Y3) & p_r(X1, Y4) & p_r(Y4, Y4) & p_r(X1, Y5) & p_r(Y5, Y5)) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5))))))).
fof(ax_2, axiom, (![X6] : p_r(X6, X6))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
