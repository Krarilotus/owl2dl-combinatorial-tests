% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2, Y3] : ((p_r(X1, Y2) & p_r(X1, Y3)) => (Y2 = Y3)))).
fof(ax_2, axiom, (![X4] : ~(p_r(X4, X4)))).
fof(ax_3, axiom, (![X5, Y6, Z7] : ((p_s(X5, Y6) & p_s(Y6, Z7)) => p_s(X5, Z7)))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
