% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> (c_A(X1) | $true)))).
fof(ax_2, axiom, (![X2] : ~(c_A(X2) & $true))).
fof(ax_3, axiom, (![X3, Y4] : (p_r(Y4, X3) => $true))).
fof(ax_4, axiom, (![X5, Y6] : (p_s(X5, Y6) => ((?[Y7] : (p_r(Y7, X5) & $true)) & (![Y8, Y9] : ((p_r(Y8, X5) & $true & p_r(Y9, X5) & $true) => ((Y8 = Y9)))))))).
fof(ax_5, axiom, (![X10, Y11] : (p_s(Y11, X10) => p_s(X10, Y11)))).
fof(ax_6, axiom, (![X12, Y13, Z14] : ((p_s(X12, Y13) & p_s(Y13, Z14)) => p_s(X12, Z14)))).
