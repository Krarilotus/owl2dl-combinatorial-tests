% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : (p_r(X1, i_a) <=> (![Y2] : ~(p_r(Y2, X1) & $false))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
