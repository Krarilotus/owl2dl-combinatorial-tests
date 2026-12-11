% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : (c_B(X1) <=> (?[Y2, Y3] : (p_r(X1, Y2) & p_r(Y2, i_a) & p_r(X1, Y3) & p_r(Y3, i_a) & (Y2 != Y3)))))).
fof(ax_2, axiom, (![X4, X5, X6] : ((p_s(X4, X5) & p_s(X5, X6)) => p_s(X4, X6)))).
fof(ax_3, axiom, (![X7, Y8] : (p_s(Y8, X7) <=> p_s(X7, Y8)))).
fof(ax_4, axiom, (![X9, Y10] : (p_r(X9, Y10) => (c_B(X9) | p_s(X9, i_a))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
