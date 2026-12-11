% Question: A_sub_B
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1] : p_r(X1, X1))).
fof(ax_2, axiom, (![X2, Y3, Z10] : ((named(X2) & named(Y3) & (![Y4, Y5, Y6] : ((p_r(Y4, X2) & $false & p_r(Y5, X2) & $false & p_r(Y6, X2) & $false) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6)))) & (![Y7, Y8, Y9] : ((p_r(Y7, Y3) & $false & p_r(Y8, Y3) & $false & p_r(Y9, Y3) & $false) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9)))) & named(Z10) & $true & $true) => (X2 = Y3)))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
