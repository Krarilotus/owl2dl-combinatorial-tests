% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_s(X1, Y2) <=> p_s(X1, Y2)))).
fof(ax_2, axiom, (![X3, Y4, Y5] : ((p_s(X3, Y4) & p_s(X3, Y5)) => (Y4 = Y5)))).
fof(ax_3, axiom, (i_a != i_b)).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
