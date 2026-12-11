% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($false => p_r(Y2, X1)))).
fof(ax_2, axiom, (![X3, X4, X5] : ((p_r(X4, X3) & $true) => p_r(X5, X3)))).
fof(ax_3, axiom, (i_a != i_b)).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
