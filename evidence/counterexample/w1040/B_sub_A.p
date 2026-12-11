% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3, Y4] : (p_s(Y2, Y3) & ($true & (![Y5] : ~(p_r(Y3, Y5) & $false))) & p_s(Y2, Y4) & ($true & (![Y6] : ~(p_r(Y4, Y6) & $false))) & (Y3 != Y4))) & (![Y7, Y8, Y9] : ((p_s(Y2, Y7) & ($true & (![Y10] : ~(p_r(Y7, Y10) & $false))) & p_s(Y2, Y8) & ($true & (![Y11] : ~(p_r(Y8, Y11) & $false))) & p_s(Y2, Y9) & ($true & (![Y12] : ~(p_r(Y9, Y12) & $false)))) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9)))))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
