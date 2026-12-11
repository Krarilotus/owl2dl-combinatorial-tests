% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : ((p_s(X1, X2) & p_s(X2, X3)) => $true))).
fof(ax_2, axiom, (![X4, Y5] : ~(p_r(X4, Y5) & p_r(Y5, X4)))).
fof(ax_3, axiom, (c_A(i_b) & p_r(i_b, i_b))).
