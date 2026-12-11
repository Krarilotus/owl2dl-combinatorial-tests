% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => $false))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(Y4, X3) <=> p_s(Y4, X3)))).
fof(ax_3, axiom, (![X5, Y6] : (p_r(X5, Y6) => (![Y7, Y8] : ((p_r(Y7, Y6) & (![Y9, Y10, Y11] : ((p_r(Y7, Y9) & p_s(Y9, Y9) & p_r(Y7, Y10) & p_s(Y10, Y10) & p_r(Y7, Y11) & p_s(Y11, Y11)) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11)))) & p_r(Y8, Y6) & (![Y12, Y13, Y14] : ((p_r(Y8, Y12) & p_s(Y12, Y12) & p_r(Y8, Y13) & p_s(Y13, Y13) & p_r(Y8, Y14) & p_s(Y14, Y14)) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14))))) => ((Y7 = Y8))))))).
fof(ax_4, axiom, (![X15, Y16, Y17] : ((p_s(X15, Y16) & p_s(X15, Y17)) => (Y16 = Y17)))).
fof(ax_5, axiom, (![Y18, Y19] : ((p_r(Y18, i_a) & (~(((Y18 = i_b)))) & p_r(Y19, i_a) & (~(((Y19 = i_b))))) => ((Y18 = Y19))))).
