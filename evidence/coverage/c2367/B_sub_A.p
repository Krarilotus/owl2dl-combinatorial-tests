% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(Y2, X1) <=> p_r(X1, Y2)))).
fof(ax_2, axiom, (![X3, Y4] : (p_s(X3, Y4) => (p_r(i_b, Y4) | $false)))).
fof(ax_3, axiom, (i_a != i_b)).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
