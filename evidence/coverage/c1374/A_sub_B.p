% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : (c_B(X1) <=> (((?[Y2, Y3] : (p_r(X1, Y2) & $false & p_r(X1, Y3) & $false & (Y2 != Y3))) & (![Y4, Y5, Y6] : ((p_r(X1, Y4) & $false & p_r(X1, Y5) & $false & p_r(X1, Y6) & $false) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6))))) | $false)))).
fof(ax_2, axiom, (![X7] : ~(((?[Y8, Y9] : (p_r(X7, Y8) & $false & p_r(X7, Y9) & $false & (Y8 != Y9))) & (![Y10, Y11, Y12] : ((p_r(X7, Y10) & $false & p_r(X7, Y11) & $false & p_r(X7, Y12) & $false) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12))))) & $false))).
fof(ax_3, axiom, (![X13, X14, X15] : ((p_s(X13, X14) & p_s(X14, X15)) => $true))).
fof(ax_4, axiom, (![X16, Y17] : (p_s(X16, Y17) <=> p_s(Y17, X16)))).
fof(ax_5, axiom, (![X18, Y19] : (p_r(Y19, X18) => $true))).
fof(ax_6, axiom, (![X20, Y21, Y22] : ((p_r(X20, Y21) & p_r(X20, Y22)) => (Y21 = Y22)))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
