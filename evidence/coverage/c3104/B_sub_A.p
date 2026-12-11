% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : ((p_r(X1, X2) & $true) => p_s(X3, X1)))).
fof(ax_2, axiom, (![X4, Y5] : ($false <=> p_s(Y5, X4)))).
fof(ax_3, axiom, (i_a = i_b)).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
