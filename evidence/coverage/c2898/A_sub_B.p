% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ~(p_r(X1, Y2) & p_s(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(X3, Y4) => p_r(Y4, X3)))).
fof(ax_3, axiom, (![X5, Y6, Z7] : (($false & $false) => $false))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
