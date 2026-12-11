% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : ((?[Y2, Y3] : (p_r(X1, Y2) & p_s(i_b, Y2) & p_r(X1, Y3) & p_s(i_b, Y3) & (Y2 != Y3))) => p_r(X1, i_a)))).
fof(ax_2, axiom, (![X4, X5, X6] : ((p_r(X4, X5) & p_s(X5, X6)) => $true))).
fof(ax_3, axiom, (![X7] : p_r(X7, X7))).
fof(ax_4, axiom, (![X8, Y9, Z10] : ((p_s(Y9, X8) & p_s(Z10, Y9)) => p_s(Z10, X8)))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
