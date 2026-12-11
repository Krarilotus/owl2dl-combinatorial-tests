% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ~(p_s(X1, Y2) & p_s(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(X3, Y4) <=> p_r(Y4, X3)))).
fof(ax_3, axiom, (![X5, Y6] : (p_s(X5, Y6) => (![Y7, Y8, Y9] : ((p_s(Y7, X5) & (?[Y10] : (p_s(Y7, Y10) & p_s(Y10, Y10))) & p_s(Y8, X5) & (?[Y11] : (p_s(Y8, Y11) & p_s(Y11, Y11))) & p_s(Y9, X5) & (?[Y12] : (p_s(Y9, Y12) & p_s(Y12, Y12)))) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9))))))).
fof(ax_4, axiom, (![X13, Y14] : ($true => $true))).
fof(ax_5, axiom, (![X15, Y16] : (p_s(Y16, X15) => ~(p_s(X15, Y16))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
