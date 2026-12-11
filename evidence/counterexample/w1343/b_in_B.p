% Question: b_in_B
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> ($false | (?[Y2] : ($true & ((Y2 = i_a)))))))).
fof(ax_2, axiom, (![X3] : ~($false & (?[Y4] : ($true & ((Y4 = i_a))))))).
fof(query, axiom, (~c_B(i_b))).
