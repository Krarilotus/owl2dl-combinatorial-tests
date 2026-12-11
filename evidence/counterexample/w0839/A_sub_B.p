% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : ~(c_A(X1) & p_r(i_a, X1)))).
fof(ax_2, axiom, (![X2, Y3] : (p_r(X2, Y3) <=> $true))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
