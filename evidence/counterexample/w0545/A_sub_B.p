% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![Y1] : ($true => $true))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
