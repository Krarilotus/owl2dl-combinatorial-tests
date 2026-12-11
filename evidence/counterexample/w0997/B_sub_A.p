% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3, Y4] : (p_s(X1, Y3) & $true & p_s(X1, Y4) & $true & (Y3 != Y4))) & (![Y5, Y6, Y7] : ((p_s(X1, Y5) & $true & p_s(X1, Y6) & $true & p_s(X1, Y7) & $true) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7)))))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
