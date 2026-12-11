% Question: B_sub_A
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1] : (c_B(X1) <=> (c_A(X1) | (?[Y2] : (p_r(Y2, X1) & p_s(i_b, Y2))))))).
fof(ax_2, axiom, (![X3] : ~(c_A(X3) & (?[Y4] : (p_r(Y4, X3) & p_s(i_b, Y4)))))).
fof(ax_3, axiom, (![X5, Y6, Z7] : ((p_s(Y6, X5) & p_s(Z7, Y6)) => p_s(Z7, X5)))).
fof(ax_4, axiom, (![X8, Y9, Z10] : ((named(X8) & named(Y9) & (p_s(X8, i_a) & p_s(i_a, X8)) & (p_s(Y9, i_a) & p_s(i_a, Y9)) & named(Z10) & p_r(Z10, X8) & p_r(Z10, Y9)) => (X8 = Y9)))).
fof(ax_5, axiom, (i_a = i_b)).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
