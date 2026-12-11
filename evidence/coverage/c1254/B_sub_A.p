% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (((?[Y2] : (p_s(X1, Y2) & p_r(i_b, Y2))) & (![Y3, Y4] : ((p_s(X1, Y3) & p_r(i_b, Y3) & p_s(X1, Y4) & p_r(i_b, Y4)) => ((Y3 = Y4))))) <=> p_s(X1, X1)))).
fof(ax_2, axiom, (![X5, Y6, Y7] : ((p_s(Y6, X5) & p_s(Y7, X5)) => (Y6 = Y7)))).
fof(ax_3, axiom, (![X8, Y9] : (p_r(Y9, X8) => ~(p_r(X8, Y9))))).
fof(ax_4, axiom, ~(p_s(i_a, i_a))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
