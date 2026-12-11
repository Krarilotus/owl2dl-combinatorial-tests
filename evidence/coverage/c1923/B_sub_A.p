% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : ((![Y2] : (p_r(X1, Y2) => p_r(Y2, i_a))) <=> p_r(X1, X1)))).
fof(ax_2, axiom, (![X3] : ~(p_s(X3, X3)))).
fof(ax_3, axiom, ~(p_s(i_a, i_b))).
fof(ax_4, axiom, (i_a != i_b)).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
