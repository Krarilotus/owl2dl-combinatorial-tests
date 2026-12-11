% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_s(X1, Y2) <=> $false))).
fof(ax_2, axiom, (![X3, X4, Y5] : ((p_r(X3, Y5) & p_r(X4, Y5)) => (X3 = X4)))).
fof(ax_3, axiom, (i_a != i_b)).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
