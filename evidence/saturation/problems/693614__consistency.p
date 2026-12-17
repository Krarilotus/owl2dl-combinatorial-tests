% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3, Y4] : (p_r(Y3, Y2) & p_s(Y3, i_a) & p_r(Y4, Y2) & p_s(Y4, i_a) & (Y3 != Y4))) & (![Y5, Y6, Y7] : ((p_r(Y5, Y2) & p_s(Y5, i_a) & p_r(Y6, Y2) & p_s(Y6, i_a) & p_r(Y7, Y2) & p_s(Y7, i_a)) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7)))))))).
fof(ax_2, axiom, (![X8, Y9, Y10] : ((p_r(X8, Y9) & p_r(X8, Y10)) => (Y9 = Y10)))).
