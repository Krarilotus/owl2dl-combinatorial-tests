% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ~(p_s(X1, Y2) & p_r(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4, Z5] : (($true & $true) => $true))).
fof(ax_3, axiom, ~($false)).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
