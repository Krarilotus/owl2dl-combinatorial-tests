% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> (((X1 = i_a) | (X1 = i_b)) | (?[Y2] : ($true & c_B(Y2))))))).
fof(ax_2, axiom, (![X3] : ~(((X3 = i_a) | (X3 = i_b)) & (?[Y4] : ($true & c_B(Y4)))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
