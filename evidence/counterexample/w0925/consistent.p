% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) => ~(p_r(Y2, X1))))).
fof(ax_2, axiom, (?[Y3, Y4] : (p_r(Y3, i_a) & ((Y3 = i_a) | (Y3 = i_b)) & p_r(Y4, i_a) & ((Y4 = i_a) | (Y4 = i_b)) & (Y3 != Y4)))).
