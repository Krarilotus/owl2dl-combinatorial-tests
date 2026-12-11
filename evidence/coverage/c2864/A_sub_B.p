% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : ((p_r(X2, X1) & p_s(X2, X3)) => $true))).
fof(ax_2, axiom, (![X4, Y5, Y6] : ((p_s(X4, Y5) & p_s(X4, Y6)) => (Y5 = Y6)))).
fof(ax_3, axiom, (![X7, Y8] : (p_r(Y8, X7) => ~(p_r(X7, Y8))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
