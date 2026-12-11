% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => (?[Y3, Y4] : (p_r(Y3, X1) & (![Y5, Y6, Y7] : ((p_r(Y3, Y5) & $true & p_r(Y3, Y6) & $true & p_r(Y3, Y7) & $true) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7)))) & p_r(Y4, X1) & (![Y8, Y9, Y10] : ((p_r(Y4, Y8) & $true & p_r(Y4, Y9) & $true & p_r(Y4, Y10) & $true) => ((Y8 = Y9) | (Y8 = Y10) | (Y9 = Y10)))) & (Y3 != Y4)))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
