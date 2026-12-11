% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true <=> p_r(Y2, X1)))).
fof(ax_2, axiom, (![X3] : p_s(X3, X3))).
fof(ax_3, axiom, (![X4, Y5, Z6] : (($true & $true) => $true))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
