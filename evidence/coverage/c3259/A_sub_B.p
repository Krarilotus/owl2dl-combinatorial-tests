% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : ~(p_r(X1, i_b) & (![Y2, Y3, Y4] : ((p_s(Y2, X1) & $true & p_s(Y3, X1) & $true & p_s(Y4, X1) & $true) => ((Y2 = Y3) | (Y2 = Y4) | (Y3 = Y4))))))).
fof(ax_2, axiom, (![X5, X6, X7] : ((p_s(X5, X6) & p_r(X7, X6)) => $true))).
fof(ax_3, axiom, (![X8, Y9, Y10] : ((p_s(X8, Y9) & p_s(X8, Y10)) => (Y9 = Y10)))).
fof(ax_4, axiom, (i_a = i_b)).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
