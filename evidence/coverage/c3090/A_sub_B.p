% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_s(X1, Y2) <=> p_s(X1, Y2)))).
fof(ax_2, axiom, (![X3, X4, Y5] : ((p_s(Y5, X3) & p_s(Y5, X4)) => (X3 = X4)))).
fof(ax_3, axiom, ~(p_s(i_b, i_b))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
