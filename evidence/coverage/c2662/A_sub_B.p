% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : ((p_r(X1, X2) & p_r(X3, X2)) => $true))).
fof(ax_2, axiom, (![X4, Y5] : (p_r(X4, Y5) <=> $false))).
fof(ax_3, axiom, (![X6, Y7, Y8] : ((p_s(Y7, X6) & p_s(Y8, X6)) => (Y7 = Y8)))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
