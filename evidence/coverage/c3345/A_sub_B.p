% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : ((p_s(X2, X1) & p_r(X3, X2)) => p_r(X3, X1)))).
fof(ax_2, axiom, (![X4, X5, Y6] : ((p_s(X4, Y6) & p_s(X5, Y6)) => (X4 = X5)))).
fof(ax_3, axiom, ~(p_r(i_b, i_b))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
