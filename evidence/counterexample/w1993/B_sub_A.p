% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> ($true | (?[Y2] : ($false & $true)))))).
fof(ax_2, axiom, (![X3] : ~($true & (?[Y4] : ($false & $true))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
