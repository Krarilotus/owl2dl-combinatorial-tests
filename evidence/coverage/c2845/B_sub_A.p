% Question: B_sub_A
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2, Y3] : ((p_s(X1, Y2) & p_s(X1, Y3)) => (Y2 = Y3)))).
fof(ax_2, axiom, (![X4] : $true)).
fof(ax_3, axiom, (![X5] : ~(p_s(X5, X5)))).
fof(ax_4, axiom, (![X6, Y7, Z20] : ((named(X6) & named(Y7) & (?[Y8] : ($false & ((?[Y9, Y10] : (p_s(Y9, Y8) & c_B(Y9) & p_s(Y10, Y8) & c_B(Y10) & (Y9 != Y10))) & (![Y11, Y12, Y13] : ((p_s(Y11, Y8) & c_B(Y11) & p_s(Y12, Y8) & c_B(Y12) & p_s(Y13, Y8) & c_B(Y13)) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13))))))) & (?[Y14] : ($false & ((?[Y15, Y16] : (p_s(Y15, Y14) & c_B(Y15) & p_s(Y16, Y14) & c_B(Y16) & (Y15 != Y16))) & (![Y17, Y18, Y19] : ((p_s(Y17, Y14) & c_B(Y17) & p_s(Y18, Y14) & c_B(Y18) & p_s(Y19, Y14) & c_B(Y19)) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))))) & named(Z20) & p_r(X6, Z20) & p_r(Y7, Z20)) => (X6 = Y7)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
