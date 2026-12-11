% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> ($false | $true)))).
fof(ax_2, axiom, (![X2] : ~($false & $true))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
