% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : ((p_r(X1, X2) & p_s(X3, X2)) => $true))).
fof(ax_2, axiom, (![X4, X5, Y6] : ((p_s(Y6, X4) & p_s(Y6, X5)) => (X4 = X5)))).
fof(ax_3, axiom, (![X7, Y8, Z9] : ((p_r(Y8, X7) & p_r(Z9, Y8)) => p_r(Z9, X7)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
