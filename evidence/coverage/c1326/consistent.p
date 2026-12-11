% Question: consistency
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2] : (p_s(Y2, X1) => (p_s(X1, X1) & ((X1 = i_b)))))).
fof(ax_2, axiom, (![X3] : ~(p_r(X3, X3)))).
fof(ax_3, axiom, (![X4, Y5, Z10] : ((named(X4) & named(Y5) & (~((?[Y6, Y7] : (p_s(X4, Y6) & p_r(Y6, Y6) & p_s(X4, Y7) & p_r(Y7, Y7) & (Y6 != Y7))))) & (~((?[Y8, Y9] : (p_s(Y5, Y8) & p_r(Y8, Y8) & p_s(Y5, Y9) & p_r(Y9, Y9) & (Y8 != Y9))))) & named(Z10) & p_r(Z10, X4) & p_r(Z10, Y5)) => (X4 = Y5)))).
fof(ax_4, axiom, (c_B(i_a) & $false)).
fof(ax_5, axiom, ~(p_r(i_a, i_b))).
