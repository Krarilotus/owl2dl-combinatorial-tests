% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, X2, Y3] : ((p_s(X1, Y3) & p_s(X2, Y3)) => (X1 = X2)))).
fof(ax_2, axiom, (~((![Y4] : ~(p_s(Y4, i_b) & p_r(i_a, Y4)))))).
fof(ax_3, axiom, (i_a = i_b)).
fof(ax_4, axiom, (i_a != i_b)).
