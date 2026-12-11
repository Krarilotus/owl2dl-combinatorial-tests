% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1] : ~(p_r(X1, X1)))).
fof(ax_2, axiom, (?[Y2, Y3] : (p_r(Y2, i_a) & ((Y2 = i_a) | (Y2 = i_b)) & p_r(Y3, i_a) & ((Y3 = i_a) | (Y3 = i_b)) & (Y2 != Y3)))).
