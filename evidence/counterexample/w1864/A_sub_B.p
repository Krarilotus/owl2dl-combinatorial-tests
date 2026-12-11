% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3, Y4] : (p_r(Y2, Y3) & (?[Y5, Y6] : (p_r(Y3, Y5) & $true & p_r(Y3, Y6) & $true & (Y5 != Y6))) & p_r(Y2, Y4) & (?[Y7, Y8] : (p_r(Y4, Y7) & $true & p_r(Y4, Y8) & $true & (Y7 != Y8))) & (Y3 != Y4))) & (![Y9, Y10, Y11] : ((p_r(Y2, Y9) & (?[Y12, Y13] : (p_r(Y9, Y12) & $true & p_r(Y9, Y13) & $true & (Y12 != Y13))) & p_r(Y2, Y10) & (?[Y14, Y15] : (p_r(Y10, Y14) & $true & p_r(Y10, Y15) & $true & (Y14 != Y15))) & p_r(Y2, Y11) & (?[Y16, Y17] : (p_r(Y11, Y16) & $true & p_r(Y11, Y17) & $true & (Y16 != Y17)))) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11)))))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
