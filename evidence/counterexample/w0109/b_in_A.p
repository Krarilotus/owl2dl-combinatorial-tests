% Question: b_in_A
% Format: fof
fof(ax_1, axiom, (![X1] : (((X1 = i_a) | (X1 = i_b)) => (![Y2] : ($true => c_A(Y2)))))).
fof(query, axiom, (~c_A(i_b))).
