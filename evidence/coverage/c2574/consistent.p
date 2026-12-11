% Question: consistency
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) <=> p_r(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4] : ($false => ($true & (![Y5] : ~(p_r(Y5, X3) & (![Y6] : ~(p_s(Y5, Y6) & $false)))))))).
fof(ax_3, axiom, (![X7, Y8, Z13] : ((named(X7) & named(Y8) & (![Y9] : (p_r(Y9, X7) => (![Y10] : (p_r(Y10, Y9) => p_s(Y10, i_a))))) & (![Y11] : (p_r(Y11, Y8) => (![Y12] : (p_r(Y12, Y11) => p_s(Y12, i_a))))) & named(Z13) & $true & $true) => (X7 = Y8)))).
fof(ax_4, axiom, ~($true)).
fof(ax_5, axiom, (i_a != i_b)).
