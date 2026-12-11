% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) => ~(p_r(Y2, X1))))).
fof(ax_2, axiom, ((?[Y3] : (p_r(Y3, i_a) & ((Y3 = i_a)))) & (![Y4, Y5] : ((p_r(Y4, i_a) & ((Y4 = i_a)) & p_r(Y5, i_a) & ((Y5 = i_a))) => ((Y4 = Y5)))))).
