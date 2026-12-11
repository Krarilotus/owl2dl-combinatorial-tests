% Question: B_sub_A
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) => (![Y3, Y4, Y5] : ((p_r(X1, Y3) & (![Y6] : ($false => ((Y6 = i_b)))) & p_r(X1, Y4) & (![Y7] : ($false => ((Y7 = i_b)))) & p_r(X1, Y5) & (![Y8] : ($false => ((Y8 = i_b))))) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5))))))).
fof(ax_2, axiom, (![X9, Y10] : (p_s(Y10, X9) => (![Y11, Y12] : ((p_s(Y10, Y11) & ((?[Y13, Y14] : (p_r(Y13, Y11) & ((Y13 = i_a) | (Y13 = i_b)) & p_r(Y14, Y11) & ((Y14 = i_a) | (Y14 = i_b)) & (Y13 != Y14))) & (![Y15, Y16, Y17] : ((p_r(Y15, Y11) & ((Y15 = i_a) | (Y15 = i_b)) & p_r(Y16, Y11) & ((Y16 = i_a) | (Y16 = i_b)) & p_r(Y17, Y11) & ((Y17 = i_a) | (Y17 = i_b))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17))))) & p_s(Y10, Y12) & ((?[Y18, Y19] : (p_r(Y18, Y12) & ((Y18 = i_a) | (Y18 = i_b)) & p_r(Y19, Y12) & ((Y19 = i_a) | (Y19 = i_b)) & (Y18 != Y19))) & (![Y20, Y21, Y22] : ((p_r(Y20, Y12) & ((Y20 = i_a) | (Y20 = i_b)) & p_r(Y21, Y12) & ((Y21 = i_a) | (Y21 = i_b)) & p_r(Y22, Y12) & ((Y22 = i_a) | (Y22 = i_b))) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22)))))) => ((Y11 = Y12))))))).
fof(ax_3, axiom, (![X23, Y24, Y25] : ((p_s(Y24, X23) & p_s(Y25, X23)) => (Y24 = Y25)))).
fof(ax_4, axiom, (![X26] : ~(p_s(X26, X26)))).
fof(ax_5, axiom, (![X27, Y28, Z37] : ((named(X27) & named(Y28) & (![Y29, Y30] : ((p_s(X27, Y29) & (![Y31] : (p_r(Y29, Y31) => p_r(Y31, i_a))) & p_s(X27, Y30) & (![Y32] : (p_r(Y30, Y32) => p_r(Y32, i_a)))) => ((Y29 = Y30)))) & (![Y33, Y34] : ((p_s(Y28, Y33) & (![Y35] : (p_r(Y33, Y35) => p_r(Y35, i_a))) & p_s(Y28, Y34) & (![Y36] : (p_r(Y34, Y36) => p_r(Y36, i_a)))) => ((Y33 = Y34)))) & named(Z37) & p_s(Z37, X27) & p_s(Z37, Y28)) => (X27 = Y28)))).
fof(ax_6, axiom, (i_a != i_b)).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
