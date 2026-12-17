% Question: b_in_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => (?[Y3] : (p_r(X1, Y3) & c_A(Y3)))))).
fof(ax_2, axiom, (![X4, X5, Y6] : ((p_r(X4, Y6) & p_r(X5, Y6)) => (X4 = X5)))).
fof(query, axiom, (~c_A(i_b))).
