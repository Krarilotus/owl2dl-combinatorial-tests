% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> (((?[Y2] : (p_r(Y2, X1) & p_s(Y2, i_a))) & (![Y3, Y4] : ((p_r(Y3, X1) & p_s(Y3, i_a) & p_r(Y4, X1) & p_s(Y4, i_a)) => ((Y3 = Y4))))) | p_s(i_a, X1))))).
fof(ax_2, axiom, (![X5] : ~(((?[Y6] : (p_r(Y6, X5) & p_s(Y6, i_a))) & (![Y7, Y8] : ((p_r(Y7, X5) & p_s(Y7, i_a) & p_r(Y8, X5) & p_s(Y8, i_a)) => ((Y7 = Y8))))) & p_s(i_a, X5)))).
fof(ax_3, axiom, (![X9, X10, X11] : ((p_s(X10, X9) & $true) => $true))).
fof(ax_4, axiom, (![X12, Y13] : (p_r(X12, Y13) => (?[Y14] : (p_s(Y13, Y14) & $true))))).
fof(ax_5, axiom, (![X15, Y16] : ($true => ((?[Y17] : (p_s(Y16, Y17) & (![Y18] : ~(p_s(Y18, Y17) & ((Y18 = i_b)))))) & (![Y19, Y20] : ((p_s(Y16, Y19) & (![Y21] : ~(p_s(Y21, Y19) & ((Y21 = i_b)))) & p_s(Y16, Y20) & (![Y22] : ~(p_s(Y22, Y20) & ((Y22 = i_b))))) => ((Y19 = Y20)))))))).
fof(ax_6, axiom, (![X23] : ~(p_r(X23, X23)))).
fof(ax_7, axiom, (i_a != i_b)).
