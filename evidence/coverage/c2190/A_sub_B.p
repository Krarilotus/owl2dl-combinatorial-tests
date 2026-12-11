% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : ((?[Y2, Y3] : (p_r(X1, Y2) & $false & p_r(X1, Y3) & $false & (Y2 != Y3))) => $false))).
fof(ax_2, axiom, (![X4, X5, X6] : ((p_r(X5, X4) & p_r(X6, X5)) => $true))).
fof(ax_3, axiom, (![X7, Y8] : ~(p_r(X7, Y8) & p_s(Y8, X7)))).
fof(ax_4, axiom, (i_a = i_b)).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
