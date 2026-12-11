% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3, Y4] : (p_r(Y3, X1) & (?[Y5] : ($true & p_r(Y5, i_a))) & p_r(Y4, X1) & (?[Y6] : ($true & p_r(Y6, i_a))) & (Y3 != Y4))) & (![Y7, Y8, Y9] : ((p_r(Y7, X1) & (?[Y10] : ($true & p_r(Y10, i_a))) & p_r(Y8, X1) & (?[Y11] : ($true & p_r(Y11, i_a))) & p_r(Y9, X1) & (?[Y12] : ($true & p_r(Y12, i_a)))) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9)))))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
