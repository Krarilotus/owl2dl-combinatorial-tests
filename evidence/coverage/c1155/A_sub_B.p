% Question: A_sub_B
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1] : ~((![Y2] : (p_r(Y2, X1) => $true)) & p_s(i_a, X1)))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(Y4, X3) => (![Y5] : ($false => (?[Y6] : ($true & p_r(i_a, Y6)))))))).
fof(ax_3, axiom, (![X7, Y8] : (p_s(X7, Y8) => p_s(Y8, X7)))).
fof(ax_4, axiom, (![X9, Y10] : (p_s(X9, Y10) => ~(p_s(Y10, X9))))).
fof(ax_5, axiom, (![X11, Y12, Z21] : ((named(X11) & named(Y12) & (?[Y13, Y14] : (p_r(Y13, X11) & (![Y15] : (p_s(Y15, Y13) => p_s(Y15, Y15))) & p_r(Y14, X11) & (![Y16] : (p_s(Y16, Y14) => p_s(Y16, Y16))) & (Y13 != Y14))) & (?[Y17, Y18] : (p_r(Y17, Y12) & (![Y19] : (p_s(Y19, Y17) => p_s(Y19, Y19))) & p_r(Y18, Y12) & (![Y20] : (p_s(Y20, Y18) => p_s(Y20, Y20))) & (Y17 != Y18))) & named(Z21) & $true & $true) => (X11 = Y12)))).
fof(ax_6, axiom, ~(p_r(i_b, i_b))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
