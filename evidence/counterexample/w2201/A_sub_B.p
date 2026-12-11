% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) <=> p_r(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4] : ($true => ((?[Y5, Y6] : (p_r(Y5, Y4) & $true & p_r(Y6, Y4) & $true & (Y5 != Y6))) & (![Y7, Y8, Y9] : ((p_r(Y7, Y4) & $true & p_r(Y8, Y4) & $true & p_r(Y9, Y4) & $true) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9)))))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
