% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1] : ~($true & (?[Y2] : (p_r(X1, Y2) & p_r(Y2, Y2)))))).
fof(ax_2, axiom, (![X3, Y4] : (p_s(X3, Y4) => p_r(Y4, X3)))).
fof(ax_3, axiom, (c_A(i_b) & $false)).
fof(ax_4, axiom, (i_a = i_b)).
