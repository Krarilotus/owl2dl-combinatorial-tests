% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> ($false | (?[Y2] : ($true & ((Y2 = i_a)))))))).
fof(ax_2, axiom, (![X3] : ~($false & (?[Y4] : ($true & ((Y4 = i_a))))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
