% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_s(X1, Y2) => p_s(X1, Y2)))).
fof(ax_2, axiom, (![X3, Y4] : ~(p_s(X3, Y4) & p_r(Y4, X3)))).
fof(ax_3, axiom, (![X5, Y6, Z7] : (($true & $true) => $true))).
fof(ax_4, axiom, ((?[Y8] : (p_r(Y8, i_a) & (?[Y9] : (p_s(Y8, Y9) & ((Y9 = i_a)))))) & (![Y10, Y11] : ((p_r(Y10, i_a) & (?[Y12] : (p_s(Y10, Y12) & ((Y12 = i_a)))) & p_r(Y11, i_a) & (?[Y13] : (p_s(Y11, Y13) & ((Y13 = i_a))))) => ((Y10 = Y11)))))).
fof(ax_5, axiom, (![Y14] : ($true => (![Y15, Y16, Y17] : ((p_s(Y15, Y14) & $false & p_s(Y16, Y14) & $false & p_s(Y17, Y14) & $false) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17))))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
