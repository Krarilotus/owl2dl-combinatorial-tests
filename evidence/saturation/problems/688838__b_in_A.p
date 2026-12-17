% Question: b_in_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => (?[Y3] : (p_r(Y3, X1) & c_A(Y3)))))).
fof(ax_2, axiom, (![X4, Y5, Y6] : ((p_r(X4, Y5) & p_r(X4, Y6)) => (Y5 = Y6)))).
fof(query, axiom, (~c_A(i_b))).
