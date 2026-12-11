% Question: B_sub_A
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2] : ($true <=> p_s(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(X3, Y4) => ~(p_r(Y4, X3))))).
fof(ax_3, axiom, (![X5, Y6, Z11] : ((named(X5) & named(Y6) & (?[Y7] : (p_s(X5, Y7) & (?[Y8] : (p_r(Y8, Y7) & p_r(Y8, Y8))))) & (?[Y9] : (p_s(Y6, Y9) & (?[Y10] : (p_r(Y10, Y9) & p_r(Y10, Y10))))) & named(Z11) & $true & $true) => (X5 = Y6)))).
fof(ax_4, axiom, (i_a = i_b)).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
