% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : (((?[Y2] : (p_s(Y2, X1) & p_s(Y2, Y2))) & (![Y3, Y4] : ((p_s(Y3, X1) & p_s(Y3, Y3) & p_s(Y4, X1) & p_s(Y4, Y4)) => ((Y3 = Y4))))) <=> ((X1 = i_a) | (X1 = i_b))))).
fof(ax_2, axiom, (![X5, Y6] : (p_r(X5, Y6) <=> p_r(Y6, X5)))).
fof(ax_3, axiom, (![X7, Y8] : (p_s(X7, Y8) => $true))).
fof(ax_4, axiom, ~(p_r(i_a, i_b))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
