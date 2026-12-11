% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($false <=> $false))).
fof(ax_2, axiom, (![X3, Y4] : ($false => ((?[Y5, Y6] : (p_r(X3, Y5) & (![Y7, Y8] : ((p_r(Y5, Y7) & p_r(i_b, Y7) & p_r(Y5, Y8) & p_r(i_b, Y8)) => ((Y7 = Y8)))) & p_r(X3, Y6) & (![Y9, Y10] : ((p_r(Y6, Y9) & p_r(i_b, Y9) & p_r(Y6, Y10) & p_r(i_b, Y10)) => ((Y9 = Y10)))) & (Y5 != Y6))) & (![Y11, Y12, Y13] : ((p_r(X3, Y11) & (![Y14, Y15] : ((p_r(Y11, Y14) & p_r(i_b, Y14) & p_r(Y11, Y15) & p_r(i_b, Y15)) => ((Y14 = Y15)))) & p_r(X3, Y12) & (![Y16, Y17] : ((p_r(Y12, Y16) & p_r(i_b, Y16) & p_r(Y12, Y17) & p_r(i_b, Y17)) => ((Y16 = Y17)))) & p_r(X3, Y13) & (![Y18, Y19] : ((p_r(Y13, Y18) & p_r(i_b, Y18) & p_r(Y13, Y19) & p_r(i_b, Y19)) => ((Y18 = Y19))))) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13)))))))).
fof(ax_3, axiom, (![X20] : p_r(X20, X20))).
fof(ax_4, axiom, (![X21, Y22] : (p_r(Y22, X21) => ~(p_r(X21, Y22))))).
