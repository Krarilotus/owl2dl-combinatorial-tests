% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : ((?[Y2, Y3] : (p_s(X1, Y2) & p_s(i_a, Y2) & p_s(X1, Y3) & p_s(i_a, Y3) & (Y2 != Y3))) <=> $false))).
fof(ax_2, axiom, (![X4, Y5] : (p_s(X4, Y5) => (![Y6, Y7, Y8] : ((p_s(X4, Y6) & ((?[Y9] : (p_s(Y9, Y6) & $false)) & (![Y10, Y11] : ((p_s(Y10, Y6) & $false & p_s(Y11, Y6) & $false) => ((Y10 = Y11))))) & p_s(X4, Y7) & ((?[Y12] : (p_s(Y12, Y7) & $false)) & (![Y13, Y14] : ((p_s(Y13, Y7) & $false & p_s(Y14, Y7) & $false) => ((Y13 = Y14))))) & p_s(X4, Y8) & ((?[Y15] : (p_s(Y15, Y8) & $false)) & (![Y16, Y17] : ((p_s(Y16, Y8) & $false & p_s(Y17, Y8) & $false) => ((Y16 = Y17)))))) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8))))))).
fof(ax_3, axiom, (![X18] : $true)).
fof(ax_4, axiom, ~($false)).
fof(ax_5, axiom, (i_a = i_b)).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
