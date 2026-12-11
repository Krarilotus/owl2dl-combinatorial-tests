% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : ($false <=> (?[Y2] : (p_r(X1, Y2) & $true))))).
fof(ax_2, axiom, (![X3] : ~(p_r(X3, X3)))).
fof(ax_3, axiom, (![X4, Y5] : (p_r(Y5, X4) => ~(p_r(X4, Y5))))).
fof(ax_4, axiom, (![X6, Y7, Z8] : (($true & $true) => $true))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
