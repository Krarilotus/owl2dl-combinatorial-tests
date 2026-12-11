% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ~(p_r(Y2, X1) & p_s(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4] : ($false => (?[Y5, Y6] : (p_r(X3, Y5) & ((?[Y7, Y8] : (p_r(Y5, Y7) & $true & p_r(Y5, Y8) & $true & (Y7 != Y8))) & (![Y9, Y10, Y11] : ((p_r(Y5, Y9) & $true & p_r(Y5, Y10) & $true & p_r(Y5, Y11) & $true) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11))))) & p_r(X3, Y6) & ((?[Y12, Y13] : (p_r(Y6, Y12) & $true & p_r(Y6, Y13) & $true & (Y12 != Y13))) & (![Y14, Y15, Y16] : ((p_r(Y6, Y14) & $true & p_r(Y6, Y15) & $true & p_r(Y6, Y16) & $true) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16))))) & (Y5 != Y6)))))).
fof(ax_3, axiom, (![X17, Y18] : (p_s(X17, Y18) => (?[Y19] : ($false & ($true & (![Y20] : ~(p_r(Y19, Y20) & $false)))))))).
fof(ax_4, axiom, (![X21] : p_s(X21, X21))).
fof(ax_5, axiom, (?[Y22] : (p_r(Y22, i_b) & (![Y23, Y24, Y25] : ((p_r(Y22, Y23) & p_r(Y23, Y23) & p_r(Y22, Y24) & p_r(Y24, Y24) & p_r(Y22, Y25) & p_r(Y25, Y25)) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))))).
fof(ax_6, axiom, ~($false)).
