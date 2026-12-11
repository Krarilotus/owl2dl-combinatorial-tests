% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> (c_B(X1) | p_r(X1, i_a))))).
fof(ax_2, axiom, (![X2] : ~(c_B(X2) & p_r(X2, i_a)))).
fof(ax_3, axiom, (![X3, Y4] : (p_r(X3, Y4) <=> $true))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
