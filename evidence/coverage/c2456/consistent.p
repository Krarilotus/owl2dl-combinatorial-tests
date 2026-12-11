% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3] : (p_s(X1, Y3) & (?[Y4, Y5] : (p_s(Y4, Y3) & p_s(i_a, Y4) & p_s(Y5, Y3) & p_s(i_a, Y5) & (Y4 != Y5))))) & (![Y6, Y7] : ((p_s(X1, Y6) & (?[Y8, Y9] : (p_s(Y8, Y6) & p_s(i_a, Y8) & p_s(Y9, Y6) & p_s(i_a, Y9) & (Y8 != Y9))) & p_s(X1, Y7) & (?[Y10, Y11] : (p_s(Y10, Y7) & p_s(i_a, Y10) & p_s(Y11, Y7) & p_s(i_a, Y11) & (Y10 != Y11)))) => ((Y6 = Y7)))))))).
fof(ax_2, axiom, (![X12, Y13, Y14] : ((p_s(X12, Y13) & p_s(X12, Y14)) => (Y13 = Y14)))).
fof(ax_3, axiom, (![X15] : p_r(X15, X15))).
fof(ax_4, axiom, (![X16, Y17] : (p_s(Y17, X16) => p_s(X16, Y17)))).
