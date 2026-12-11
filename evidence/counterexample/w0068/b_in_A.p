% Question: b_in_A
% Format: fof
fof(ax_1, axiom, (![X1] : (((X1 = i_a) | (X1 = i_b)) => ($true & (![Y2] : ~(p_r(X1, Y2) & $false)))))).
fof(query, axiom, (~c_A(i_b))).
