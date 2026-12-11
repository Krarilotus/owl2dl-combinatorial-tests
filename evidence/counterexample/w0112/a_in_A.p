% Question: a_in_A
% Format: fof
fof(ax_1, axiom, (![X1] : ((?[Y2] : ($true & ((Y2 = i_a) | (Y2 = i_b)))) => c_A(X1)))).
fof(query, axiom, (~c_A(i_a))).
