% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : (($true & p_r(X3, X2)) => p_s(X1, X3)))).
fof(ax_2, axiom, (![X4, Y5] : ($false => ($true | ((Y5 = i_a)))))).
fof(ax_3, axiom, (![X6] : ~(p_r(X6, X6)))).
fof(ax_4, axiom, ~($true)).
