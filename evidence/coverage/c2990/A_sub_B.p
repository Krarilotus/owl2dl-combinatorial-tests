% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(Y2, X1) <=> p_s(X1, Y2)))).
fof(ax_2, axiom, (![X3, Y4, Z5] : ((p_r(Y4, X3) & p_r(Z5, Y4)) => p_r(Z5, X3)))).
fof(ax_3, axiom, (i_a != i_b)).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
