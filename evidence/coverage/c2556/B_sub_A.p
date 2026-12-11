% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_s(X1, Y2) => $true))).
fof(ax_2, axiom, (![X3, X4, X5] : (($true & p_r(X5, X4)) => $true))).
fof(ax_3, axiom, (![X6, Y7] : ($true => (![Y8] : ~(p_r(Y8, X6) & (?[Y9] : (p_s(Y8, Y9) & $false))))))).
fof(ax_4, axiom, (![X10, Y11, Y12] : ((p_r(X10, Y11) & p_r(X10, Y12)) => (Y11 = Y12)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
