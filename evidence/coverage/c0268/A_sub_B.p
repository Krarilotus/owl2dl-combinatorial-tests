% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : ((?[Y2] : ($true & p_s(i_a, Y2))) => ((X1 = i_a) | (X1 = i_b))))).
fof(ax_2, axiom, (![X3, Y4] : ~(p_s(X3, Y4) & p_r(Y4, X3)))).
fof(ax_3, axiom, (![X5, Y6] : ($true => (![Y7, Y8, Y9] : ((p_r(Y7, X5) & $true & p_r(Y8, X5) & $true & p_r(Y9, X5) & $true) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9))))))).
fof(ax_4, axiom, (![X10, Y11] : ($false => (![Y12, Y13, Y14] : ((p_r(X10, Y12) & (![Y15, Y16] : ((p_r(Y15, Y12) & p_r(Y15, Y15) & p_r(Y16, Y12) & p_r(Y16, Y16)) => ((Y15 = Y16)))) & p_r(X10, Y13) & (![Y17, Y18] : ((p_r(Y17, Y13) & p_r(Y17, Y17) & p_r(Y18, Y13) & p_r(Y18, Y18)) => ((Y17 = Y18)))) & p_r(X10, Y14) & (![Y19, Y20] : ((p_r(Y19, Y14) & p_r(Y19, Y19) & p_r(Y20, Y14) & p_r(Y20, Y20)) => ((Y19 = Y20))))) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14))))))).
fof(ax_5, axiom, ~(p_r(i_a, i_b))).
fof(ax_6, axiom, (i_a != i_b)).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
