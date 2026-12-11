% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true <=> $false))).
fof(ax_2, axiom, (![X3] : ~(p_s(X3, X3)))).
fof(ax_3, axiom, (![X4, Y5, Z6] : (($false & $false) => $false))).
