% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> (c_B(X1) | (?[Y2] : ($true & c_B(Y2))))))).
fof(ax_2, axiom, (![X3] : ~(c_B(X3) & (?[Y4] : ($true & c_B(Y4)))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
