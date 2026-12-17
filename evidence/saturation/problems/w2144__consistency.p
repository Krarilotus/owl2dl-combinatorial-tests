% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => (?[Y3, Y4] : (p_r(Y3, Y2) & ((?[Y5] : (p_r(Y3, Y5) & $true)) & (![Y6, Y7] : ((p_r(Y3, Y6) & $true & p_r(Y3, Y7) & $true) => ((Y6 = Y7))))) & p_r(Y4, Y2) & ((?[Y8] : (p_r(Y4, Y8) & $true)) & (![Y9, Y10] : ((p_r(Y4, Y9) & $true & p_r(Y4, Y10) & $true) => ((Y9 = Y10))))) & (Y3 != Y4)))))).
