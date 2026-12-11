% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> ((~(p_s(X1, X1))) | p_s(i_a, X1))))).
fof(ax_2, axiom, (![X2] : ~((~(p_s(X2, X2))) & p_s(i_a, X2)))).
fof(ax_3, axiom, (![X3, Y4] : (p_r(Y4, X3) <=> p_s(Y4, X3)))).
fof(ax_4, axiom, (i_a != i_b)).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
