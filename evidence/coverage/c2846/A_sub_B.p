% Question: A_sub_B
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2] : ($true <=> p_s(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4] : (p_s(X3, Y4) <=> $true))).
fof(ax_3, axiom, (![X5, Y6, Z11] : ((named(X5) & named(Y6) & (![Y7] : ($true => (?[Y8] : (p_s(Y8, Y7) & c_A(Y8))))) & (![Y9] : ($true => (?[Y10] : (p_s(Y10, Y9) & c_A(Y10))))) & named(Z11) & p_r(X5, Z11) & p_r(Y6, Z11)) => (X5 = Y6)))).
fof(ax_4, axiom, (i_a = i_b)).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
