% Question: B_sub_A
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2] : (p_r(Y2, X1) => ((?[Y3] : (p_r(Y3, Y2) & p_r(i_b, Y3))) & (![Y4, Y5] : ((p_r(Y4, Y2) & p_r(i_b, Y4) & p_r(Y5, Y2) & p_r(i_b, Y5)) => ((Y4 = Y5)))))))).
fof(ax_2, axiom, (![X6, Y7] : (p_s(Y7, X6) => (p_r(i_a, Y7) & $false)))).
fof(ax_3, axiom, (![X8, Y9, Y10] : ((p_r(X8, Y9) & p_r(X8, Y10)) => (Y9 = Y10)))).
fof(ax_4, axiom, (![X11, Y12, Z17] : ((named(X11) & named(Y12) & (![Y13, Y14] : ((p_s(X11, Y13) & $true & p_s(X11, Y14) & $true) => ((Y13 = Y14)))) & (![Y15, Y16] : ((p_s(Y12, Y15) & $true & p_s(Y12, Y16) & $true) => ((Y15 = Y16)))) & named(Z17) & p_s(Z17, X11) & p_s(Z17, Y12)) => (X11 = Y12)))).
fof(ax_5, axiom, (?[Y18] : (p_r(Y18, i_b) & (![Y19] : (p_r(Y18, Y19) => $true))))).
fof(ax_6, axiom, ~(p_r(i_a, i_a))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
