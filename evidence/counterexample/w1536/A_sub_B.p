% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3, Y4] : (p_r(Y3, Y2) & $true & p_r(Y4, Y2) & $true & (Y3 != Y4))) & (![Y5, Y6, Y7] : ((p_r(Y5, Y2) & $true & p_r(Y6, Y2) & $true & p_r(Y7, Y2) & $true) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7)))))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
