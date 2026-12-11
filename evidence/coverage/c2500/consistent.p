% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) => (?[Y3, Y4] : (p_r(X1, Y3) & ((?[Y5] : (p_s(Y3, Y5) & p_r(Y5, i_a))) & (![Y6, Y7] : ((p_s(Y3, Y6) & p_r(Y6, i_a) & p_s(Y3, Y7) & p_r(Y7, i_a)) => ((Y6 = Y7))))) & p_r(X1, Y4) & ((?[Y8] : (p_s(Y4, Y8) & p_r(Y8, i_a))) & (![Y9, Y10] : ((p_s(Y4, Y9) & p_r(Y9, i_a) & p_s(Y4, Y10) & p_r(Y10, i_a)) => ((Y9 = Y10))))) & (Y3 != Y4)))))).
fof(ax_2, axiom, (![X11, Y12] : (p_r(Y12, X11) => ((?[Y13, Y14] : (p_s(Y13, Y12) & (?[Y15] : (p_s(Y15, Y13) & p_r(i_a, Y15))) & p_s(Y14, Y12) & (?[Y16] : (p_s(Y16, Y14) & p_r(i_a, Y16))) & (Y13 != Y14))) & (![Y17, Y18, Y19] : ((p_s(Y17, Y12) & (?[Y20] : (p_s(Y20, Y17) & p_r(i_a, Y20))) & p_s(Y18, Y12) & (?[Y21] : (p_s(Y21, Y18) & p_r(i_a, Y21))) & p_s(Y19, Y12) & (?[Y22] : (p_s(Y22, Y19) & p_r(i_a, Y22)))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))))))).
fof(ax_3, axiom, (![X23, Y24] : (p_r(Y24, X23) => ~(p_r(X23, Y24))))).
fof(ax_4, axiom, (![X25, Y26, Z27] : (($false & $false) => $false))).
fof(ax_5, axiom, p_r(i_b, i_b)).
