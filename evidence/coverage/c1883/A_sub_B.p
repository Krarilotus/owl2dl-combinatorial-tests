% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ~(p_r(X1, Y2) & p_s(X1, Y2)))).
fof(ax_2, axiom, (![X3, Y4] : (p_s(X3, Y4) <=> p_s(Y4, X3)))).
fof(ax_3, axiom, (![X5, Y6, Y7] : ((p_s(X5, Y6) & p_s(X5, Y7)) => (Y6 = Y7)))).
fof(ax_4, axiom, ($true & (![Y8] : ~(p_r(Y8, i_a) & (![Y9] : ($false => $false)))))).
fof(ax_5, axiom, ($true & (![Y10] : ~(p_r(i_a, Y10) & (![Y11, Y12] : ((p_r(Y11, Y10) & ((Y11 = i_a)) & p_r(Y12, Y10) & ((Y12 = i_a))) => ((Y11 = Y12)))))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
