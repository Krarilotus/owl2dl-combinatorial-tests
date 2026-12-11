% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($false => $false))).
fof(ax_2, axiom, (![X3, Y4] : (p_s(Y4, X3) <=> $false))).
fof(ax_3, axiom, $true).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
