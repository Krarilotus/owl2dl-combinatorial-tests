% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : ~(c_A(X1) & p_r(X1, i_a)))).
fof(ax_2, axiom, (![X2, Y3] : (p_r(X2, Y3) <=> $true))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
