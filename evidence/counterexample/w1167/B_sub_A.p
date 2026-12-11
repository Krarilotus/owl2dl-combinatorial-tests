% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, ((?[Y1, Y2] : (p_r(Y1, i_a) & p_r(Y1, Y1) & p_r(Y2, i_a) & p_r(Y2, Y2) & (Y1 != Y2))) & (![Y3, Y4, Y5] : ((p_r(Y3, i_a) & p_r(Y3, Y3) & p_r(Y4, i_a) & p_r(Y4, Y4) & p_r(Y5, i_a) & p_r(Y5, Y5)) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5)))))).
fof(ax_2, axiom, p_r(i_a, i_a)).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
