% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> ($false | (?[Y2] : ($true & $true)))))).
fof(ax_2, axiom, (![X3] : ~($false & (?[Y4] : ($true & $true))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
