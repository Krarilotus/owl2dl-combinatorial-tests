% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1] : $false)).
fof(ax_2, axiom, (![X2, Y3, Z4] : ((p_s(X2, Y3) & p_s(Y3, Z4)) => p_s(X2, Z4)))).
fof(ax_3, axiom, (i_a = i_b)).
