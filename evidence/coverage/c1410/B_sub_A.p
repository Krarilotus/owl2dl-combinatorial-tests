% Question: B_sub_A
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1] : (($true & (![Y2] : ~(p_r(X1, Y2) & p_s(Y2, i_b)))) <=> p_s(X1, i_b)))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(X3, Y4) <=> p_r(Y4, X3)))).
fof(ax_3, axiom, (![X5, Y6] : (p_r(X5, Y6) <=> p_r(X5, Y6)))).
fof(ax_4, axiom, (![X7, X8, Y9] : ((p_s(Y9, X7) & p_s(Y9, X8)) => (X7 = X8)))).
fof(ax_5, axiom, (![X10, Y11, Z14] : ((named(X10) & named(Y11) & ($true & (![Y12] : ~(p_s(X10, Y12) & $true))) & ($true & (![Y13] : ~(p_s(Y11, Y13) & $true))) & named(Z14) & p_s(Z14, X10) & p_s(Z14, Y11)) => (X10 = Y11)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
