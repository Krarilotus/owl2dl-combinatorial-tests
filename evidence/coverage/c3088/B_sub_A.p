% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) <=> p_r(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4, Y5] : ((p_s(Y4, X3) & p_s(Y5, X3)) => (Y4 = Y5)))).
fof(ax_3, axiom, (![X6] : p_s(X6, X6))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
