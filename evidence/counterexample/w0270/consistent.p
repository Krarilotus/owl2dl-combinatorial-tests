% Question: consistency
% Format: fof
fof(ax_1, axiom, (?[Y1] : (p_r(i_b, Y1) & ((?[Y2, Y3] : (p_r(Y1, Y2) & ((Y2 = i_a)) & p_r(Y1, Y3) & ((Y3 = i_a)) & (Y2 != Y3))) & (![Y4, Y5, Y6] : ((p_r(Y1, Y4) & ((Y4 = i_a)) & p_r(Y1, Y5) & ((Y5 = i_a)) & p_r(Y1, Y6) & ((Y6 = i_a))) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6)))))))).
