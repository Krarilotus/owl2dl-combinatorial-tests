% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) => p_s(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4] : (p_s(Y4, X3) <=> p_s(X3, Y4)))).
fof(ax_3, axiom, (![X5, Y6] : (p_r(X5, Y6) => (?[Y7] : (p_s(Y7, X5) & ((?[Y8, Y9] : (p_r(Y8, Y7) & p_r(i_b, Y8) & p_r(Y9, Y7) & p_r(i_b, Y9) & (Y8 != Y9))) & (![Y10, Y11, Y12] : ((p_r(Y10, Y7) & p_r(i_b, Y10) & p_r(Y11, Y7) & p_r(i_b, Y11) & p_r(Y12, Y7) & p_r(i_b, Y12)) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12)))))))))).
fof(ax_4, axiom, (![X13, Y14] : (p_r(X13, Y14) => (?[Y15] : (p_s(X13, Y15) & (?[Y16] : (p_s(Y16, Y15) & p_s(Y16, i_b)))))))).
fof(ax_5, axiom, (![X17, Y18, Y19] : ((p_r(Y18, X17) & p_r(Y19, X17)) => (Y18 = Y19)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
