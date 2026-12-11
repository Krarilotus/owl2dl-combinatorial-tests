% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ~(p_r(X1, Y2) & p_s(X1, Y2)))).
fof(ax_2, axiom, (![X3, Y4] : (p_s(X3, Y4) => ((?[Y5, Y6] : (p_s(Y5, Y4) & $true & p_s(Y6, Y4) & $true & (Y5 != Y6))) & (![Y7, Y8, Y9] : ((p_s(Y7, Y4) & $true & p_s(Y8, Y4) & $true & p_s(Y9, Y4) & $true) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9)))))))).
fof(ax_3, axiom, (![X10] : ~(p_r(X10, X10)))).
fof(ax_4, axiom, (![X11, Y12] : (p_r(X11, Y12) => p_r(Y12, X11)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
