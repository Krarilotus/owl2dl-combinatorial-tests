% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> ((![Y2, Y3, Y4] : ((p_r(Y2, X1) & p_r(Y2, i_b) & p_r(Y3, X1) & p_r(Y3, i_b) & p_r(Y4, X1) & p_r(Y4, i_b)) => ((Y2 = Y3) | (Y2 = Y4) | (Y3 = Y4)))) | ((X1 = i_a)))))).
fof(ax_2, axiom, (![X5] : ~((![Y6, Y7, Y8] : ((p_r(Y6, X5) & p_r(Y6, i_b) & p_r(Y7, X5) & p_r(Y7, i_b) & p_r(Y8, X5) & p_r(Y8, i_b)) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8)))) & ((X5 = i_a))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
