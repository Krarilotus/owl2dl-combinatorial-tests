% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> (($true & (![Y2] : ~(p_r(Y2, X1) & p_r(Y2, i_b)))) | ((X1 = i_a)))))).
fof(ax_2, axiom, (![X3] : ~(($true & (![Y4] : ~(p_r(Y4, X3) & p_r(Y4, i_b)))) & ((X3 = i_a))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
