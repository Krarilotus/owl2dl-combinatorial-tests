% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1] : ~(c_B(X1) & (![Y2] : ~(p_r(X1, Y2) & p_s(Y2, Y2)))))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(Y4, X3) <=> p_s(X3, Y4)))).
fof(ax_3, axiom, (![X5] : p_s(X5, X5))).
fof(ax_4, axiom, $true).
fof(ax_5, axiom, ~(p_s(i_a, i_a))).
