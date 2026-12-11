% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3, Y4] : (p_s(Y2, Y3) & $true & p_s(Y2, Y4) & $true & (Y3 != Y4))) & (![Y5, Y6, Y7] : ((p_s(Y2, Y5) & $true & p_s(Y2, Y6) & $true & p_s(Y2, Y7) & $true) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7)))))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
