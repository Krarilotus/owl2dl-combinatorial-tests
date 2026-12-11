% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, X2, Y3] : ((p_s(Y3, X1) & p_s(Y3, X2)) => (X1 = X2)))).
fof(ax_2, axiom, (![X4, Y5] : (p_r(Y5, X4) => p_r(X4, Y5)))).
fof(ax_3, axiom, (![X6, Y7] : (p_r(X6, Y7) => ~(p_r(Y7, X6))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
