% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3] : (p_r(Y3, Y2) & (![Y4, Y5] : ((p_r(Y3, Y4) & $true & p_r(Y3, Y5) & $true) => ((Y4 = Y5)))))) & (![Y6, Y7] : ((p_r(Y6, Y2) & (![Y8, Y9] : ((p_r(Y6, Y8) & $true & p_r(Y6, Y9) & $true) => ((Y8 = Y9)))) & p_r(Y7, Y2) & (![Y10, Y11] : ((p_r(Y7, Y10) & $true & p_r(Y7, Y11) & $true) => ((Y10 = Y11))))) => ((Y6 = Y7)))))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
