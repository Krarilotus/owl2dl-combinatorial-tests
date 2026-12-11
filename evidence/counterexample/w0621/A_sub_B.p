% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> ($true | (?[Y2] : (p_r(X1, Y2) & ((Y2 = i_a) | (Y2 = i_b)))))))).
fof(ax_2, axiom, (![X3] : ~($true & (?[Y4] : (p_r(X3, Y4) & ((Y4 = i_a) | (Y4 = i_b))))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
