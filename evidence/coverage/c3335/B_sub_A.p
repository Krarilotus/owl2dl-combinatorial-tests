% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_s(X1, Y2) <=> p_s(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4] : (p_s(X3, Y4) => (![Y5, Y6, Y7] : ((p_s(Y4, Y5) & ((?[Y8, Y9] : (p_s(Y5, Y8) & p_s(i_a, Y8) & p_s(Y5, Y9) & p_s(i_a, Y9) & (Y8 != Y9))) & (![Y10, Y11, Y12] : ((p_s(Y5, Y10) & p_s(i_a, Y10) & p_s(Y5, Y11) & p_s(i_a, Y11) & p_s(Y5, Y12) & p_s(i_a, Y12)) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12))))) & p_s(Y4, Y6) & ((?[Y13, Y14] : (p_s(Y6, Y13) & p_s(i_a, Y13) & p_s(Y6, Y14) & p_s(i_a, Y14) & (Y13 != Y14))) & (![Y15, Y16, Y17] : ((p_s(Y6, Y15) & p_s(i_a, Y15) & p_s(Y6, Y16) & p_s(i_a, Y16) & p_s(Y6, Y17) & p_s(i_a, Y17)) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17))))) & p_s(Y4, Y7) & ((?[Y18, Y19] : (p_s(Y7, Y18) & p_s(i_a, Y18) & p_s(Y7, Y19) & p_s(i_a, Y19) & (Y18 != Y19))) & (![Y20, Y21, Y22] : ((p_s(Y7, Y20) & p_s(i_a, Y20) & p_s(Y7, Y21) & p_s(i_a, Y21) & p_s(Y7, Y22) & p_s(i_a, Y22)) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22)))))) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7))))))).
fof(ax_3, axiom, (![X23, X24, Y25] : ((p_s(Y25, X23) & p_s(Y25, X24)) => (X23 = X24)))).
fof(ax_4, axiom, (![X26, Y27] : (p_r(Y27, X26) => ~(p_r(X26, Y27))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
