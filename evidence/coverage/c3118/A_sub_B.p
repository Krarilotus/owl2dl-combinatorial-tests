% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : ((p_r(X2, X1) & p_s(X2, X3)) => $true))).
fof(ax_2, axiom, (![X4, Y5] : (p_s(X4, Y5) <=> p_s(Y5, X4)))).
fof(ax_3, axiom, (![X6, Y7] : (p_s(X6, Y7) => ~(p_s(Y7, X6))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
