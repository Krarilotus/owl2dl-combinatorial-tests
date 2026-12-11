% Question: a_in_B
% Format: fof
fof(ax_1, axiom, (![X1] : p_r(X1, X1))).
fof(ax_2, axiom, (![Y2, Y3, Y4] : ((p_r(Y2, i_a) & p_r(Y2, Y2) & p_r(Y3, i_a) & p_r(Y3, Y3) & p_r(Y4, i_a) & p_r(Y4, Y4)) => ((Y2 = Y3) | (Y2 = Y4) | (Y3 = Y4))))).
fof(query, axiom, (~c_B(i_a))).
