% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : (c_B(X1) <=> (p_r(X1, X1) | $true)))).
fof(ax_2, axiom, (![X2] : ~(p_r(X2, X2) & $true))).
fof(ax_3, axiom, (![X3, Y4] : ~(p_r(X3, Y4) & p_r(Y4, X3)))).
fof(ax_4, axiom, (![X5, Y6] : (p_r(Y6, X5) => (c_B(X5) | p_s(i_a, X5))))).
fof(ax_5, axiom, (![X7, Y8] : (p_s(Y8, X7) => ~(p_s(X7, Y8))))).
fof(ax_6, axiom, (![Y9, Y10] : ((p_r(Y9, i_b) & (?[Y11] : (p_r(Y9, Y11) & c_B(Y11))) & p_r(Y10, i_b) & (?[Y12] : (p_r(Y10, Y12) & c_B(Y12)))) => ((Y9 = Y10))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
