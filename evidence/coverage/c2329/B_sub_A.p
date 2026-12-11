% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : ((![Y2] : (p_r(X1, Y2) => p_r(Y2, i_a))) <=> ((X1 = i_a))))).
fof(ax_2, axiom, (![X3, X4, Y5] : ((p_s(Y5, X3) & p_s(Y5, X4)) => (X3 = X4)))).
fof(ax_3, axiom, (?[Y6] : (p_r(Y6, i_b) & (~(p_s(i_a, Y6)))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
