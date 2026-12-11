% Question: consistency
% Format: fof
fof(ax_1, axiom, ((?[Y1, Y2] : (p_s(Y1, i_a) & ((Y1 = i_a)) & p_s(Y2, i_a) & ((Y2 = i_a)) & (Y1 != Y2))) & (![Y3, Y4, Y5] : ((p_s(Y3, i_a) & ((Y3 = i_a)) & p_s(Y4, i_a) & ((Y4 = i_a)) & p_s(Y5, i_a) & ((Y5 = i_a))) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5)))))).
