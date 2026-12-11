% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(Y2, X1) <=> p_r(X1, Y2)))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(Y4, X3) => p_r(X3, Y4)))).
fof(ax_3, axiom, (![X5, Y6] : (p_s(X5, Y6) => ~(p_s(Y6, X5))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
