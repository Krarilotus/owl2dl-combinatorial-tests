% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1] : ~(p_r(X1, X1)))).
fof(ax_2, axiom, ((?[Y2, Y3] : (p_r(i_a, Y2) & ((Y2 = i_a) | (Y2 = i_b)) & p_r(i_a, Y3) & ((Y3 = i_a) | (Y3 = i_b)) & (Y2 != Y3))) & (![Y4, Y5, Y6] : ((p_r(i_a, Y4) & ((Y4 = i_a) | (Y4 = i_b)) & p_r(i_a, Y5) & ((Y5 = i_a) | (Y5 = i_b)) & p_r(i_a, Y6) & ((Y6 = i_a) | (Y6 = i_b))) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6)))))).
