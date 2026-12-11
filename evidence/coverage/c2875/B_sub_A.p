% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) => p_r(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(Y4, X3) => ~(p_r(X3, Y4))))).
fof(ax_3, axiom, (![X5, Y6, Z7] : (($true & $true) => $true))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
