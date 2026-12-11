% Question: consistency
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2, Z5] : ((named(X1) & named(Y2) & (![Y3] : ($false => ((Y3 = i_a) | (Y3 = i_b)))) & (![Y4] : ($false => ((Y4 = i_a) | (Y4 = i_b)))) & named(Z5) & $true & $true) => (X1 = Y2)))).
fof(ax_2, axiom, (i_a != i_b)).
