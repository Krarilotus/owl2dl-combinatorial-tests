% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : (($true & p_r(X3, X2)) => p_r(X3, X1)))).
fof(ax_2, axiom, (![X4, Y5] : (p_s(Y5, X4) => p_s(Y5, X4)))).
fof(ax_3, axiom, (![X6, Y7] : ($true <=> $true))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
