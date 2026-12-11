% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> (p_r(X1, X1) | p_r(X1, i_b))))).
fof(ax_2, axiom, (![X2] : ~(p_r(X2, X2) & p_r(X2, i_b)))).
fof(ax_3, axiom, p_r(i_a, i_a)).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
