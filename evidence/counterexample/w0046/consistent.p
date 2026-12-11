% Question: consistency
% Format: fof
fof(ax_1, axiom, ((?[Y1, Y2] : (p_s(i_b, Y1) & ((Y1 = i_b)) & p_s(i_b, Y2) & ((Y2 = i_b)) & (Y1 != Y2))) & (![Y3, Y4, Y5] : ((p_s(i_b, Y3) & ((Y3 = i_b)) & p_s(i_b, Y4) & ((Y4 = i_b)) & p_s(i_b, Y5) & ((Y5 = i_b))) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5)))))).
