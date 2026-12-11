% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, ((?[Y1, Y2] : (p_r(Y1, i_a) & ($true & (![Y3] : ~(p_r(Y1, Y3) & $false))) & p_r(Y2, i_a) & ($true & (![Y4] : ~(p_r(Y2, Y4) & $false))) & (Y1 != Y2))) & (![Y5, Y6, Y7] : ((p_r(Y5, i_a) & ($true & (![Y8] : ~(p_r(Y5, Y8) & $false))) & p_r(Y6, i_a) & ($true & (![Y9] : ~(p_r(Y6, Y9) & $false))) & p_r(Y7, i_a) & ($true & (![Y10] : ~(p_r(Y7, Y10) & $false)))) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7)))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
