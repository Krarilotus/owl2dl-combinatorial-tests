% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($false => p_r(Y2, X1)))).
fof(ax_2, axiom, ~(p_s(i_a, i_b))).
fof(ax_3, axiom, (i_a != i_b)).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
