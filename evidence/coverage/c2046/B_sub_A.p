% Question: B_sub_A
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1] : (p_s(i_b, X1) => ($true & (![Y2] : ~(p_s(Y2, X1) & ((Y2 = i_a)))))))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(Y4, X3) => p_r(X3, Y4)))).
fof(ax_3, axiom, (![X5, Y6] : (p_r(Y6, X5) <=> p_r(X5, Y6)))).
fof(ax_4, axiom, (![X7, Y8] : ($true => ($true & (![Y9] : ~(p_r(Y9, X7) & ((?[Y10] : (p_s(Y10, Y9) & p_r(Y10, i_a))) & (![Y11, Y12] : ((p_s(Y11, Y9) & p_r(Y11, i_a) & p_s(Y12, Y9) & p_r(Y12, i_a)) => ((Y11 = Y12))))))))))).
fof(ax_5, axiom, (![X13, X14, Y15] : ((p_s(Y15, X13) & p_s(Y15, X14)) => (X13 = X14)))).
fof(ax_6, axiom, (![X16, Y17, Z18] : ((named(X16) & named(Y17) & $true & $true & named(Z18) & $true & $true) => (X16 = Y17)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
