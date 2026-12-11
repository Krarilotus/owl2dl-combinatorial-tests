% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : (($true & p_s(X2, X3)) => p_r(X3, X1)))).
fof(ax_2, axiom, (![X4, Y5] : (p_s(X4, Y5) <=> $true))).
fof(ax_3, axiom, $true).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
