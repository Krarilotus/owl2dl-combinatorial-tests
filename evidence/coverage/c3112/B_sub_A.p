% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2, Y3] : ((p_r(X1, Y2) & p_r(X1, Y3)) => (Y2 = Y3)))).
fof(ax_2, axiom, (![X4] : ~(p_s(X4, X4)))).
fof(ax_3, axiom, ~(p_r(i_b, i_a))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
