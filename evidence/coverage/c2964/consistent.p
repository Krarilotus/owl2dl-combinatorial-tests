% Question: consistency
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2] : ~(p_s(X1, Y2) & p_s(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(Y4, X3) => (![Y5] : ($false => (![Y6, Y7] : ((p_s(Y6, Y5) & c_B(Y6) & p_s(Y7, Y5) & c_B(Y7)) => ((Y6 = Y7))))))))).
fof(ax_3, axiom, (![X8, Y9, Z10] : ((named(X8) & named(Y9) & $true & $true & named(Z10) & p_r(X8, Z10) & p_r(Y9, Z10)) => (X8 = Y9)))).
fof(ax_4, axiom, p_s(i_a, i_a)).
fof(ax_5, axiom, ~(p_r(i_b, i_a))).
