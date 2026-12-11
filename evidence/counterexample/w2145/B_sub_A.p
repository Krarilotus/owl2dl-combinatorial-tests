% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => (?[Y3, Y4] : (p_r(Y3, Y2) & ((?[Y5, Y6] : (p_r(Y3, Y5) & $true & p_r(Y3, Y6) & $true & (Y5 != Y6))) & (![Y7, Y8, Y9] : ((p_r(Y3, Y7) & $true & p_r(Y3, Y8) & $true & p_r(Y3, Y9) & $true) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9))))) & p_r(Y4, Y2) & ((?[Y10, Y11] : (p_r(Y4, Y10) & $true & p_r(Y4, Y11) & $true & (Y10 != Y11))) & (![Y12, Y13, Y14] : ((p_r(Y4, Y12) & $true & p_r(Y4, Y13) & $true & p_r(Y4, Y14) & $true) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14))))) & (Y3 != Y4)))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
