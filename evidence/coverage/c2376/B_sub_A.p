% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_s(X1, Y2) <=> p_s(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(X3, Y4) <=> p_s(X3, Y4)))).
fof(ax_3, axiom, (![X5, Y6] : ($false => ((?[Y7, Y8] : (p_s(Y7, Y6) & (?[Y9, Y10] : (p_s(Y9, Y7) & $true & p_s(Y10, Y7) & $true & (Y9 != Y10))) & p_s(Y8, Y6) & (?[Y11, Y12] : (p_s(Y11, Y8) & $true & p_s(Y12, Y8) & $true & (Y11 != Y12))) & (Y7 != Y8))) & (![Y13, Y14, Y15] : ((p_s(Y13, Y6) & (?[Y16, Y17] : (p_s(Y16, Y13) & $true & p_s(Y17, Y13) & $true & (Y16 != Y17))) & p_s(Y14, Y6) & (?[Y18, Y19] : (p_s(Y18, Y14) & $true & p_s(Y19, Y14) & $true & (Y18 != Y19))) & p_s(Y15, Y6) & (?[Y20, Y21] : (p_s(Y20, Y15) & $true & p_s(Y21, Y15) & $true & (Y20 != Y21)))) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15)))))))).
fof(ax_4, axiom, (![X22] : ~(p_r(X22, X22)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
