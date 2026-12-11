% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => $true))).
fof(ax_2, axiom, (![X3, Y4] : ($true => (?[Y5] : (p_s(Y5, X3) & $true))))).
fof(ax_3, axiom, (![X6, Y7] : (p_r(Y7, X6) => ((?[Y8] : (p_r(Y8, Y7) & (?[Y9] : (p_s(Y9, Y8) & c_B(Y9))))) & (![Y10, Y11] : ((p_r(Y10, Y7) & (?[Y12] : (p_s(Y12, Y10) & c_B(Y12))) & p_r(Y11, Y7) & (?[Y13] : (p_s(Y13, Y11) & c_B(Y13)))) => ((Y10 = Y11)))))))).
fof(ax_4, axiom, (i_a = i_b)).
fof(ax_5, axiom, (i_a != i_b)).
