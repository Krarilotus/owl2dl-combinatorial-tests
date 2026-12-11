% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : ((p_s(X2, X1) & p_r(X2, X3)) => p_r(X1, X3)))).
fof(ax_2, axiom, (![X4, Y5] : (p_r(X4, Y5) => p_r(Y5, X4)))).
fof(ax_3, axiom, (?[Y6] : (p_s(i_a, Y6) & (?[Y7] : (p_s(Y6, Y7) & $true))))).
fof(ax_4, axiom, (i_a = i_b)).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
