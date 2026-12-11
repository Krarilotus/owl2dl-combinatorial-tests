% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (p_r(X1, i_a) <=> (?[Y2] : ($true & c_A(Y2)))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
