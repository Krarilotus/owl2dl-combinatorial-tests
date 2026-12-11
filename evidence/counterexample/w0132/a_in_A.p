% Question: a_in_A
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> ((![Y2] : ($true => c_A(Y2))) | ((X1 = i_a)))))).
fof(ax_2, axiom, (![X3] : ~((![Y4] : ($true => c_A(Y4))) & ((X3 = i_a))))).
fof(query, axiom, (~c_A(i_a))).
