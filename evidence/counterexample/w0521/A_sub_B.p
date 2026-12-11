% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> ((![Y2, Y3] : ((p_r(Y2, X1) & p_r(Y2, i_b) & p_r(Y3, X1) & p_r(Y3, i_b)) => ((Y2 = Y3)))) | ((X1 = i_a)))))).
fof(ax_2, axiom, (![X4] : ~((![Y5, Y6] : ((p_r(Y5, X4) & p_r(Y5, i_b) & p_r(Y6, X4) & p_r(Y6, i_b)) => ((Y5 = Y6)))) & ((X4 = i_a))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
