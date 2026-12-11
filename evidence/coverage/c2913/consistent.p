% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true <=> p_r(Y2, X1)))).
fof(ax_2, axiom, (![X3] : $false)).
fof(ax_3, axiom, (![Y4] : (p_s(Y4, i_b) => $true))).
fof(ax_4, axiom, ~(p_r(i_b, i_a))).
