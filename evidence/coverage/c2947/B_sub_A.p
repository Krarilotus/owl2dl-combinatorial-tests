% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_s(X1, Y2) <=> p_s(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4] : ($true <=> $true))).
fof(ax_3, axiom, (![X5, Y6] : (p_s(Y6, X5) => (![Y7, Y8, Y9] : ((p_s(X5, Y7) & ((?[Y10] : (p_s(Y7, Y10) & ((Y10 = i_b)))) & (![Y11, Y12] : ((p_s(Y7, Y11) & ((Y11 = i_b)) & p_s(Y7, Y12) & ((Y12 = i_b))) => ((Y11 = Y12))))) & p_s(X5, Y8) & ((?[Y13] : (p_s(Y8, Y13) & ((Y13 = i_b)))) & (![Y14, Y15] : ((p_s(Y8, Y14) & ((Y14 = i_b)) & p_s(Y8, Y15) & ((Y15 = i_b))) => ((Y14 = Y15))))) & p_s(X5, Y9) & ((?[Y16] : (p_s(Y9, Y16) & ((Y16 = i_b)))) & (![Y17, Y18] : ((p_s(Y9, Y17) & ((Y17 = i_b)) & p_s(Y9, Y18) & ((Y18 = i_b))) => ((Y17 = Y18)))))) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9))))))).
fof(ax_4, axiom, (![X19, Y20] : ($false => (?[Y21] : (p_r(Y20, Y21) & (?[Y22] : (p_s(Y22, Y21) & p_r(Y22, i_b)))))))).
fof(ax_5, axiom, (![X23, Y24] : (p_r(Y24, X23) => (![Y25] : (p_r(Y25, Y24) => (![Y26] : ($true => p_r(Y26, Y26)))))))).
fof(ax_6, axiom, (![X27, Y28] : (p_s(Y28, X27) => p_s(X27, Y28)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
