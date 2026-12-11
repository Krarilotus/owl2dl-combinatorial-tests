% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, X2, Y3] : ((p_s(X1, Y3) & p_s(X2, Y3)) => (X1 = X2)))).
fof(ax_2, axiom, (![X4, Y5] : (p_s(Y5, X4) => ~(p_s(X4, Y5))))).
fof(ax_3, axiom, (![X6, Y7, Z8] : ((p_r(Y7, X6) & p_r(Z8, Y7)) => p_r(Z8, X6)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
