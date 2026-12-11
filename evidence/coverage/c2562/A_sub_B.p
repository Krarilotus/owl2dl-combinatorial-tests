% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) => (![Y3, Y4] : ((p_r(Y3, Y2) & $true & p_r(Y4, Y2) & $true) => ((Y3 = Y4))))))).
fof(ax_2, axiom, (![X5] : p_r(X5, X5))).
fof(ax_3, axiom, (![X6, Y7] : (p_s(X6, Y7) => ~(p_s(Y7, X6))))).
fof(ax_4, axiom, (i_a = i_b)).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
