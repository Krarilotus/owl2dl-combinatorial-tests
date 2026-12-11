% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, X2, Y3] : ((p_r(Y3, X1) & p_r(Y3, X2)) => (X1 = X2)))).
fof(ax_2, axiom, (![X4, Y5, Z6] : (($false & $false) => $false))).
fof(ax_3, axiom, ~(p_s(i_b, i_a))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
