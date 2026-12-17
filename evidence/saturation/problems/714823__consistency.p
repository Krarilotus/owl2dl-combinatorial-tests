% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3, Y4] : (p_r(Y2, Y3) & p_s(Y3, i_a) & p_r(Y2, Y4) & p_s(Y4, i_a) & (Y3 != Y4))) & (![Y5, Y6, Y7] : ((p_r(Y2, Y5) & p_s(Y5, i_a) & p_r(Y2, Y6) & p_s(Y6, i_a) & p_r(Y2, Y7) & p_s(Y7, i_a)) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7)))))))).
fof(ax_2, axiom, (![X8, X9, Y10] : ((p_r(X8, Y10) & p_r(X9, Y10)) => (X8 = X9)))).
