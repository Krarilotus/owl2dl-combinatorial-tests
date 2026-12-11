% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : (($true & p_r(X3, X2)) => $true))).
fof(ax_2, axiom, (![X4, Y5] : ~(p_r(Y5, X4) & p_s(Y5, X4)))).
fof(ax_3, axiom, (![X6, Y7] : (p_s(X6, Y7) => (![Y8, Y9, Y10] : ((p_r(Y8, X6) & $true & p_r(Y9, X6) & $true & p_r(Y10, X6) & $true) => ((Y8 = Y9) | (Y8 = Y10) | (Y9 = Y10))))))).
fof(ax_4, axiom, ~($false)).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
