% Question: consistency
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1] : (p_r(i_a, X1) <=> $true))).
fof(ax_2, axiom, (![X2, Y3] : (p_s(Y3, X2) => ((?[Y4] : (p_s(Y4, Y3) & (?[Y5] : (p_s(Y5, Y4) & p_r(Y5, Y5))))) & (![Y6, Y7] : ((p_s(Y6, Y3) & (?[Y8] : (p_s(Y8, Y6) & p_r(Y8, Y8))) & p_s(Y7, Y3) & (?[Y9] : (p_s(Y9, Y7) & p_r(Y9, Y9)))) => ((Y6 = Y7)))))))).
fof(ax_3, axiom, (![X10, Y11, Y12] : ((p_r(Y11, X10) & p_r(Y12, X10)) => (Y11 = Y12)))).
fof(ax_4, axiom, (![X13, Y14] : (p_r(Y14, X13) => p_r(X13, Y14)))).
fof(ax_5, axiom, (![X15, Y16] : (p_r(Y16, X15) => ~(p_r(X15, Y16))))).
fof(ax_6, axiom, (![X17, Y18, Z27] : ((named(X17) & named(Y18) & (?[Y19, Y20] : (p_r(X17, Y19) & (![Y21] : ~(p_s(Y21, Y19) & p_s(Y21, Y21))) & p_r(X17, Y20) & (![Y22] : ~(p_s(Y22, Y20) & p_s(Y22, Y22))) & (Y19 != Y20))) & (?[Y23, Y24] : (p_r(Y18, Y23) & (![Y25] : ~(p_s(Y25, Y23) & p_s(Y25, Y25))) & p_r(Y18, Y24) & (![Y26] : ~(p_s(Y26, Y24) & p_s(Y26, Y26))) & (Y23 != Y24))) & named(Z27) & p_s(X17, Z27) & p_s(Y18, Z27)) => (X17 = Y18)))).
