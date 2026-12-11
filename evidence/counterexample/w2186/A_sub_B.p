% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3] : (p_r(Y3, X1) & ((?[Y4] : (p_r(Y3, Y4) & $true)) & (![Y5, Y6] : ((p_r(Y3, Y5) & $true & p_r(Y3, Y6) & $true) => ((Y5 = Y6))))))) & (![Y7, Y8] : ((p_r(Y7, X1) & ((?[Y9] : (p_r(Y7, Y9) & $true)) & (![Y10, Y11] : ((p_r(Y7, Y10) & $true & p_r(Y7, Y11) & $true) => ((Y10 = Y11))))) & p_r(Y8, X1) & ((?[Y12] : (p_r(Y8, Y12) & $true)) & (![Y13, Y14] : ((p_r(Y8, Y13) & $true & p_r(Y8, Y14) & $true) => ((Y13 = Y14)))))) => ((Y7 = Y8)))))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
