% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> (($true & (![Y2] : ~(p_r(Y2, X1) & $false))) | p_r(X1, X1))))).
fof(ax_2, axiom, (![X3] : ~(($true & (![Y4] : ~(p_r(Y4, X3) & $false))) & p_r(X3, X3)))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
