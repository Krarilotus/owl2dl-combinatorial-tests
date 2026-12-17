% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3, Y4] : (p_r(Y2, Y3) & $true & p_r(Y2, Y4) & $true & (Y3 != Y4))) & (![Y5, Y6, Y7] : ((p_r(Y2, Y5) & $true & p_r(Y2, Y6) & $true & p_r(Y2, Y7) & $true) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7)))))))).
fof(ax_2, axiom, (![X8, X9, Y10] : ((p_r(X8, Y10) & p_r(X9, Y10)) => (X8 = X9)))).
