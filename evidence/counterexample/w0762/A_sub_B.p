% Question: A_sub_B
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2] : ($true => p_r(Y2, Y2)))).
fof(ax_2, axiom, (![X3, Y4, Z5] : ((named(X3) & named(Y4) & $true & $true & named(Z5) & $true & $true) => (X3 = Y4)))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
