% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : (($true & $true) => $true))).
fof(ax_2, axiom, (![X4, Y5] : ($false => p_r(X4, Y5)))).
fof(ax_3, axiom, (![X6, Y7] : (p_s(Y7, X6) => p_s(X6, Y7)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
