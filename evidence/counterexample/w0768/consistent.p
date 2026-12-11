% Question: consistency
% Format: fof
fof(ax_1, axiom, ((?[Y1, Y2] : (p_r(i_a, Y1) & (![Y3] : ($true => ((Y3 = i_a)))) & p_r(i_a, Y2) & (![Y4] : ($true => ((Y4 = i_a)))) & (Y1 != Y2))) & (![Y5, Y6, Y7] : ((p_r(i_a, Y5) & (![Y8] : ($true => ((Y8 = i_a)))) & p_r(i_a, Y6) & (![Y9] : ($true => ((Y9 = i_a)))) & p_r(i_a, Y7) & (![Y10] : ($true => ((Y10 = i_a))))) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7)))))).
