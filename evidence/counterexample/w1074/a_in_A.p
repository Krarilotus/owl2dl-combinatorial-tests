% Question: a_in_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ($true & (![Y3] : ~(p_s(X1, Y3) & ($true & (![Y4] : ~(p_r(Y3, Y4) & $false))))))))).
fof(query, axiom, (~c_A(i_a))).
