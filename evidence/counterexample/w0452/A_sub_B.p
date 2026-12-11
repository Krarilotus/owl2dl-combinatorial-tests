% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> (p_s(i_a, X1) | $true)))).
fof(ax_2, axiom, (![X2] : ~(p_s(i_a, X2) & $true))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
