% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : ((p_s(X2, X1) & p_s(X3, X2)) => p_s(X3, X1)))).
fof(ax_2, axiom, (![X4, Y5] : (p_r(X4, Y5) <=> p_r(Y5, X4)))).
fof(ax_3, axiom, (![X6, X7, Y8] : ((p_r(Y8, X6) & p_r(Y8, X7)) => (X6 = X7)))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
