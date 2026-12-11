% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> ($true | ((X1 = i_a) | (X1 = i_b)))))).
fof(ax_2, axiom, (![X2] : ~($true & ((X2 = i_a) | (X2 = i_b))))).
