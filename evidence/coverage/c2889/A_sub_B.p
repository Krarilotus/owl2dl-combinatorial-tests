% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) <=> p_s(Y2, X1)))).
fof(ax_2, axiom, (![X3, X4, Y5] : ((p_s(Y5, X3) & p_s(Y5, X4)) => (X3 = X4)))).
fof(ax_3, axiom, ~($false)).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
