% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : (($true & p_r(X2, X3)) => p_s(X3, X1)))).
fof(ax_2, axiom, (![X4, Y5] : (p_r(Y5, X4) => $false))).
fof(ax_3, axiom, (![X6, X7, Y8] : ((p_r(X6, Y8) & p_r(X7, Y8)) => (X6 = X7)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
