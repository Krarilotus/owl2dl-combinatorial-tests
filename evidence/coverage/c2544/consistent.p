% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) <=> p_r(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(Y4, X3) => (?[Y5, Y6] : (p_r(Y4, Y5) & (?[Y7] : (p_r(Y5, Y7) & $false)) & p_r(Y4, Y6) & (?[Y8] : (p_r(Y6, Y8) & $false)) & (Y5 != Y6)))))).
fof(ax_3, axiom, (![X9] : ~(p_r(X9, X9)))).
fof(ax_4, axiom, $false).
