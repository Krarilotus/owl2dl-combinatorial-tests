% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3] : (p_r(Y3, Y2) & (![Y4, Y5, Y6] : ((p_r(Y3, Y4) & $true & p_r(Y3, Y5) & $true & p_r(Y3, Y6) & $true) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6)))))) & (![Y7, Y8] : ((p_r(Y7, Y2) & (![Y9, Y10, Y11] : ((p_r(Y7, Y9) & $true & p_r(Y7, Y10) & $true & p_r(Y7, Y11) & $true) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11)))) & p_r(Y8, Y2) & (![Y12, Y13, Y14] : ((p_r(Y8, Y12) & $true & p_r(Y8, Y13) & $true & p_r(Y8, Y14) & $true) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14))))) => ((Y7 = Y8)))))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
