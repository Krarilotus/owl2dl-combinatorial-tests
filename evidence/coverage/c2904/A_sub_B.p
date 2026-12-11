% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : ~(p_s(X1, X1)))).
fof(ax_2, axiom, (![X2, Y3, Z4] : ((p_r(Y3, X2) & p_r(Z4, Y3)) => p_r(Z4, X2)))).
fof(ax_3, axiom, (i_a != i_b)).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
