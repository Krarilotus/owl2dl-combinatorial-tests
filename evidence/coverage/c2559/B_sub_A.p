% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : ((p_r(X1, X2) & p_s(X2, X3)) => $true))).
fof(ax_2, axiom, (![X4] : p_r(X4, X4))).
fof(ax_3, axiom, (![X5, Y6] : (p_s(X5, Y6) => p_s(Y6, X5)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
