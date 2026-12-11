% Question: A_sub_B
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1] : ~(((?[Y2, Y3] : (p_r(Y2, X1) & $false & p_r(Y3, X1) & $false & (Y2 != Y3))) & (![Y4, Y5, Y6] : ((p_r(Y4, X1) & $false & p_r(Y5, X1) & $false & p_r(Y6, X1) & $false) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6))))) & $true))).
fof(ax_2, axiom, (![X7, X8, X9] : ((p_r(X8, X7) & p_r(X8, X9)) => $true))).
fof(ax_3, axiom, (![X10, Y11] : ($true <=> $true))).
fof(ax_4, axiom, (![X12, Y13] : (p_r(X12, Y13) => (![Y14] : ($false => ((?[Y15, Y16] : (p_s(Y15, Y14) & p_r(i_b, Y15) & p_s(Y16, Y14) & p_r(i_b, Y16) & (Y15 != Y16))) & (![Y17, Y18, Y19] : ((p_s(Y17, Y14) & p_r(i_b, Y17) & p_s(Y18, Y14) & p_r(i_b, Y18) & p_s(Y19, Y14) & p_r(i_b, Y19)) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))))))))).
fof(ax_5, axiom, (![X20, Y21, Z26] : ((named(X20) & named(Y21) & (![Y22] : (p_s(X20, Y22) => (![Y23] : ($true => c_B(Y23))))) & (![Y24] : (p_s(Y21, Y24) => (![Y25] : ($true => c_B(Y25))))) & named(Z26) & p_s(Z26, X20) & p_s(Z26, Y21)) => (X20 = Y21)))).
fof(ax_6, axiom, (i_a = i_b)).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
