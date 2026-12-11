% Question: B_sub_A
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2, Z5] : ((named(X1) & named(Y2) & (?[Y3] : ($true & c_A(Y3))) & (?[Y4] : ($true & c_A(Y4))) & named(Z5) & $true & $true) => (X1 = Y2)))).
fof(ax_2, axiom, (i_a != i_b)).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
