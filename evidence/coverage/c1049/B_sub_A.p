% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : ~((~(c_B(X1))) & p_s(X1, i_b)))).
fof(ax_2, axiom, (![X2, Y3] : (p_r(X2, Y3) => $false))).
fof(ax_3, axiom, (![X4, X5, X6] : ((p_r(X4, X5) & p_s(X5, X6)) => p_r(X4, X6)))).
fof(ax_4, axiom, (![X7] : ~(p_s(X7, X7)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
