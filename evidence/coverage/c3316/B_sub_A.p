% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ~(p_r(X1, Y2) & p_s(Y2, X1)))).
fof(ax_2, axiom, (![X3] : ~(p_r(X3, X3)))).
fof(ax_3, axiom, (![X4, Y5, Z6] : (($true & $true) => $true))).
fof(ax_4, axiom, (?[Y7] : (p_s(Y7, i_a) & ((Y7 = i_a) | (Y7 = i_b))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
