% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1] : ((![Y2] : (p_s(Y2, X1) => p_r(Y2, i_b))) <=> p_r(i_b, X1)))).
fof(ax_2, axiom, (![X3, Y4] : ~(p_r(X3, Y4) & p_s(X3, Y4)))).
fof(ax_3, axiom, (![X5, Y6] : ($true => (![Y7] : ~(p_r(X5, Y7) & (~(((Y7 = i_a))))))))).
fof(ax_4, axiom, (![X8, Y9] : ($true => ($true & (![Y10] : ~(p_s(Y10, Y9) & (![Y11, Y12, Y13] : ((p_s(Y10, Y11) & p_r(Y11, Y11) & p_s(Y10, Y12) & p_r(Y12, Y12) & p_s(Y10, Y13) & p_r(Y13, Y13)) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13)))))))))).
fof(ax_5, axiom, (i_a != i_b)).
