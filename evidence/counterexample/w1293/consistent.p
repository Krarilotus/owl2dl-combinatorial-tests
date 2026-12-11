% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) => ((?[Y3, Y4] : (p_r(Y3, Y2) & ((Y3 = i_b)) & p_r(Y4, Y2) & ((Y4 = i_b)) & (Y3 != Y4))) & (![Y5, Y6, Y7] : ((p_r(Y5, Y2) & ((Y5 = i_b)) & p_r(Y6, Y2) & ((Y6 = i_b)) & p_r(Y7, Y2) & ((Y7 = i_b))) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7)))))))).
fof(ax_2, axiom, p_r(i_a, i_a)).
