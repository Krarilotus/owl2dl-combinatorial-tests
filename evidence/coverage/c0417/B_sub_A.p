% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : ((p_r(X1, X2) & p_s(X3, X2)) => $true))).
fof(ax_2, axiom, (![X4, Y5] : ($true => (c_B(X4) & p_s(X4, X4))))).
fof(ax_3, axiom, (![X6, Y7] : ($false => ((?[Y8, Y9] : (p_r(Y8, X6) & (?[Y10] : (p_s(Y10, Y8) & p_r(i_b, Y10))) & p_r(Y9, X6) & (?[Y11] : (p_s(Y11, Y9) & p_r(i_b, Y11))) & (Y8 != Y9))) & (![Y12, Y13, Y14] : ((p_r(Y12, X6) & (?[Y15] : (p_s(Y15, Y12) & p_r(i_b, Y15))) & p_r(Y13, X6) & (?[Y16] : (p_s(Y16, Y13) & p_r(i_b, Y16))) & p_r(Y14, X6) & (?[Y17] : (p_s(Y17, Y14) & p_r(i_b, Y17)))) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))))))).
fof(ax_4, axiom, (![X18, Y19] : (p_s(Y19, X18) => (![Y20] : ~(p_r(Y20, Y19) & (![Y21, Y22, Y23] : ((p_r(Y20, Y21) & ((Y21 = i_a) | (Y21 = i_b)) & p_r(Y20, Y22) & ((Y22 = i_a) | (Y22 = i_b)) & p_r(Y20, Y23) & ((Y23 = i_a) | (Y23 = i_b))) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23))))))))).
fof(ax_5, axiom, (![X24, Y25] : (p_s(X24, Y25) => p_s(Y25, X24)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
