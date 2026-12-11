% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : (p_r(X1, X1) <=> p_s(X1, i_b)))).
fof(ax_2, axiom, p_r(i_a, i_a)).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
