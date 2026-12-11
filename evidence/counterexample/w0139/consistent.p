% Question: consistency
% Format: fof
fof(ax_1, axiom, ((?[Y1, Y2] : (p_r(Y1, i_b) & ((Y1 = i_a)) & p_r(Y2, i_b) & ((Y2 = i_a)) & (Y1 != Y2))) & (![Y3, Y4, Y5] : ((p_r(Y3, i_b) & ((Y3 = i_a)) & p_r(Y4, i_b) & ((Y4 = i_a)) & p_r(Y5, i_b) & ((Y5 = i_a))) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5)))))).
