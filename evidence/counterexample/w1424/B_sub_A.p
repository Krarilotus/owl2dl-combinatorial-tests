% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> (p_r(X1, i_a) | (?[Y2] : ($true & $true)))))).
fof(ax_2, axiom, (![X3] : ~(p_r(X3, i_a) & (?[Y4] : ($true & $true))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
