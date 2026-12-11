% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ~(p_r(X1, Y2) & p_r(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(Y4, X3) => $true))).
fof(ax_3, axiom, p_r(i_a, i_b)).
fof(ax_4, axiom, (i_a != i_b)).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
