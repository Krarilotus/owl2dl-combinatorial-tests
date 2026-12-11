% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(Y2, X1) => p_s(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4] : ~(p_r(X3, Y4) & p_s(Y4, X3)))).
fof(ax_3, axiom, (![X5, Y6] : ($false => (?[Y7] : (p_s(X5, Y7) & (![Y8, Y9] : ((p_s(Y7, Y8) & p_r(i_b, Y8) & p_s(Y7, Y9) & p_r(i_b, Y9)) => ((Y8 = Y9))))))))).
fof(ax_4, axiom, (![X10] : $false)).
