% Question: B_sub_A
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, X2, X3] : (($true & p_s(X2, X3)) => p_r(X1, X3)))).
fof(ax_2, axiom, (![X4, Y5] : (p_r(X4, Y5) <=> p_r(X4, Y5)))).
fof(ax_3, axiom, (![X6, Y7] : (p_s(Y7, X6) => (![Y8] : (p_r(Y7, Y8) => ((Y8 = i_a) | (Y8 = i_b))))))).
fof(ax_4, axiom, (![X9, X10, Y11] : ((p_s(X9, Y11) & p_s(X10, Y11)) => (X9 = X10)))).
fof(ax_5, axiom, (![X12, Y13, Z26] : ((named(X12) & named(Y13) & (![Y14] : (p_r(X12, Y14) => ((?[Y15, Y16] : (p_s(Y15, Y14) & p_s(i_b, Y15) & p_s(Y16, Y14) & p_s(i_b, Y16) & (Y15 != Y16))) & (![Y17, Y18, Y19] : ((p_s(Y17, Y14) & p_s(i_b, Y17) & p_s(Y18, Y14) & p_s(i_b, Y18) & p_s(Y19, Y14) & p_s(i_b, Y19)) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))))) & (![Y20] : (p_r(Y13, Y20) => ((?[Y21, Y22] : (p_s(Y21, Y20) & p_s(i_b, Y21) & p_s(Y22, Y20) & p_s(i_b, Y22) & (Y21 != Y22))) & (![Y23, Y24, Y25] : ((p_s(Y23, Y20) & p_s(i_b, Y23) & p_s(Y24, Y20) & p_s(i_b, Y24) & p_s(Y25, Y20) & p_s(i_b, Y25)) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))))) & named(Z26) & p_r(X12, Z26) & p_r(Y13, Z26)) => (X12 = Y13)))).
fof(ax_6, axiom, (?[Y27] : ($true & (![Y28, Y29, Y30] : ((p_s(Y28, Y27) & p_s(Y28, i_b) & p_s(Y29, Y27) & p_s(Y29, i_b) & p_s(Y30, Y27) & p_s(Y30, i_b)) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30))))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
