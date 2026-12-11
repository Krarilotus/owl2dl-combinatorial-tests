% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> ($true | (?[Y2] : (p_s(X1, Y2) & p_r(Y2, i_a))))))).
fof(ax_2, axiom, (![X3] : ~($true & (?[Y4] : (p_s(X3, Y4) & p_r(Y4, i_a)))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
