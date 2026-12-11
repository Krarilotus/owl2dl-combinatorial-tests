% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2, Z3] : (($true & $true) => $true))).
fof(ax_2, axiom, $true).
fof(ax_3, axiom, ~($false)).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
