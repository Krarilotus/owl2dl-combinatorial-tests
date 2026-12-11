% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : ((p_r(X1, X2) & p_s(X3, X2)) => p_r(X1, X3)))).
fof(ax_2, axiom, (![X4, Y5] : (p_s(X4, Y5) => ~(p_s(Y5, X4))))).
fof(ax_3, axiom, ~(p_s(i_b, i_a))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
