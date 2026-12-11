% Question: consistency
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2] : (p_s(Y2, X1) <=> $false))).
fof(ax_2, axiom, (![X3] : p_r(X3, X3))).
fof(ax_3, axiom, (![X4] : ~(p_r(X4, X4)))).
fof(ax_4, axiom, (![X5, Y6, Z13] : ((named(X5) & named(Y6) & (?[Y7] : ($false & (![Y8, Y9] : ((p_r(Y8, Y7) & ((Y8 = i_a) | (Y8 = i_b)) & p_r(Y9, Y7) & ((Y9 = i_a) | (Y9 = i_b))) => ((Y8 = Y9)))))) & (?[Y10] : ($false & (![Y11, Y12] : ((p_r(Y11, Y10) & ((Y11 = i_a) | (Y11 = i_b)) & p_r(Y12, Y10) & ((Y12 = i_a) | (Y12 = i_b))) => ((Y11 = Y12)))))) & named(Z13) & p_s(Z13, X5) & p_s(Z13, Y6)) => (X5 = Y6)))).
fof(ax_5, axiom, ((?[Y14] : (p_r(Y14, i_a) & (![Y15] : (p_r(Y15, Y14) => $false)))) & (![Y16, Y17] : ((p_r(Y16, i_a) & (![Y18] : (p_r(Y18, Y16) => $false)) & p_r(Y17, i_a) & (![Y19] : (p_r(Y19, Y17) => $false))) => ((Y16 = Y17)))))).
