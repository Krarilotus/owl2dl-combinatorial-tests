% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : ((p_s(X2, X1) & p_r(X3, X2)) => p_r(X3, X1)))).
fof(ax_2, axiom, (![X4, Y5, Y6] : ((p_s(Y5, X4) & p_s(Y6, X4)) => (Y5 = Y6)))).
fof(ax_3, axiom, (![X7] : p_s(X7, X7))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
