% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : ((![Y2] : ($true => p_s(Y2, Y2))) <=> p_s(X1, X1)))).
fof(ax_2, axiom, (![X3] : (c_B(X3) <=> (c_B(X3) | (![Y4, Y5] : ((p_r(Y4, X3) & ((Y4 = i_a) | (Y4 = i_b)) & p_r(Y5, X3) & ((Y5 = i_a) | (Y5 = i_b))) => ((Y4 = Y5)))))))).
fof(ax_3, axiom, (![X6] : ~(c_B(X6) & (![Y7, Y8] : ((p_r(Y7, X6) & ((Y7 = i_a) | (Y7 = i_b)) & p_r(Y8, X6) & ((Y8 = i_a) | (Y8 = i_b))) => ((Y7 = Y8))))))).
fof(ax_4, axiom, (![X9] : ~(p_s(X9, X9)))).
fof(ax_5, axiom, ($true & (![Y10] : ~(p_r(i_b, Y10) & (![Y11, Y12] : ((p_s(Y10, Y11) & p_s(Y11, i_b) & p_s(Y10, Y12) & p_s(Y12, i_b)) => ((Y11 = Y12)))))))).
fof(ax_6, axiom, (i_a != i_b)).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
