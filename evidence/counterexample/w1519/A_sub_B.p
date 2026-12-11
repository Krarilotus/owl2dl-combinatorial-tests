% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> (p_s(X1, X1) | p_r(i_a, X1))))).
fof(ax_2, axiom, (![X2] : ~(p_s(X2, X2) & p_r(i_a, X2)))).
fof(ax_3, axiom, (![X3, Y4] : (p_r(X3, Y4) <=> $true))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
