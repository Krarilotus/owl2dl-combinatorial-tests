% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) => p_r(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(Y4, X3) => (~($true))))).
fof(ax_3, axiom, (![X5] : ~(p_s(X5, X5)))).
fof(ax_4, axiom, (![X6, Y7] : (p_s(X6, Y7) => ~(p_s(Y7, X6))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
