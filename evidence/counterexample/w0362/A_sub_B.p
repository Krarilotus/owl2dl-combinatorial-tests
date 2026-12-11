% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, ((?[Y1, Y2] : (p_r(i_a, Y1) & (![Y3] : ($true => c_A(Y3))) & p_r(i_a, Y2) & (![Y4] : ($true => c_A(Y4))) & (Y1 != Y2))) & (![Y5, Y6, Y7] : ((p_r(i_a, Y5) & (![Y8] : ($true => c_A(Y8))) & p_r(i_a, Y6) & (![Y9] : ($true => c_A(Y9))) & p_r(i_a, Y7) & (![Y10] : ($true => c_A(Y10)))) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7)))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
