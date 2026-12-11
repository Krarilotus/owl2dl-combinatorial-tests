% Question: b_in_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2, Z3] : (($true & $true) => $true))).
fof(ax_2, axiom, $true).
fof(ax_3, axiom, ~($false)).
fof(query, axiom, (~c_B(i_b))).
