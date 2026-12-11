% Question: consistency
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) => ~(p_r(Y2, X1))))).
fof(ax_2, axiom, (![X3, Y4, Z17] : ((named(X3) & named(Y4) & (?[Y5, Y6] : (p_s(X3, Y5) & (![Y7, Y8] : ((p_r(Y7, Y5) & $true & p_r(Y8, Y5) & $true) => ((Y7 = Y8)))) & p_s(X3, Y6) & (![Y9, Y10] : ((p_r(Y9, Y6) & $true & p_r(Y10, Y6) & $true) => ((Y9 = Y10)))) & (Y5 != Y6))) & (?[Y11, Y12] : (p_s(Y4, Y11) & (![Y13, Y14] : ((p_r(Y13, Y11) & $true & p_r(Y14, Y11) & $true) => ((Y13 = Y14)))) & p_s(Y4, Y12) & (![Y15, Y16] : ((p_r(Y15, Y12) & $true & p_r(Y16, Y12) & $true) => ((Y15 = Y16)))) & (Y11 != Y12))) & named(Z17) & p_r(X3, Z17) & p_r(Y4, Z17)) => (X3 = Y4)))).
fof(ax_3, axiom, $false).
fof(ax_4, axiom, ~(p_r(i_a, i_b))).
