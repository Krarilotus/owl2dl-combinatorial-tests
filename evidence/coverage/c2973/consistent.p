% Question: consistency
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> (p_s(X1, i_b) | (![Y2, Y3] : ((p_r(Y2, X1) & p_r(Y2, Y2) & p_r(Y3, X1) & p_r(Y3, Y3)) => ((Y2 = Y3)))))))).
fof(ax_2, axiom, (![X4] : ~(p_s(X4, i_b) & (![Y5, Y6] : ((p_r(Y5, X4) & p_r(Y5, Y5) & p_r(Y6, X4) & p_r(Y6, Y6)) => ((Y5 = Y6))))))).
fof(ax_3, axiom, (![X7, Y8] : ($true <=> $false))).
fof(ax_4, axiom, (![X9, Y10] : ~(p_r(X9, Y10) & p_s(Y10, X9)))).
fof(ax_5, axiom, (![X11, Y12] : (p_s(Y12, X11) => p_s(X11, Y12)))).
fof(ax_6, axiom, (![X13, Y14, Z17] : ((named(X13) & named(Y14) & (?[Y15] : (p_r(Y15, X13) & $true)) & (?[Y16] : (p_r(Y16, Y14) & $true)) & named(Z17) & p_s(X13, Z17) & p_s(Y14, Z17)) => (X13 = Y14)))).
