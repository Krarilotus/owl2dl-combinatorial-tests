% Question: B_sub_A
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2, Z9] : ((named(X1) & named(Y2) & (![Y3, Y4, Y5] : ((p_r(X1, Y3) & $false & p_r(X1, Y4) & $false & p_r(X1, Y5) & $false) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5)))) & (![Y6, Y7, Y8] : ((p_r(Y2, Y6) & $false & p_r(Y2, Y7) & $false & p_r(Y2, Y8) & $false) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8)))) & named(Z9) & $true & $true) => (X1 = Y2)))).
fof(ax_2, axiom, p_r(i_a, i_a)).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
