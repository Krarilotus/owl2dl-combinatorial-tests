% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3, Y4] : (p_r(Y3, Y2) & ($true & (![Y5] : ~(p_r(Y3, Y5) & $false))) & p_r(Y4, Y2) & ($true & (![Y6] : ~(p_r(Y4, Y6) & $false))) & (Y3 != Y4))) & (![Y7, Y8, Y9] : ((p_r(Y7, Y2) & ($true & (![Y10] : ~(p_r(Y7, Y10) & $false))) & p_r(Y8, Y2) & ($true & (![Y11] : ~(p_r(Y8, Y11) & $false))) & p_r(Y9, Y2) & ($true & (![Y12] : ~(p_r(Y9, Y12) & $false)))) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9)))))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
