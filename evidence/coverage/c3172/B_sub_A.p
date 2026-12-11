% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) => (?[Y3] : (p_r(Y3, Y2) & p_r(i_a, Y3)))))).
fof(ax_2, axiom, (![X4, X5, Y6] : ((p_s(X4, Y6) & p_s(X5, Y6)) => (X4 = X5)))).
fof(ax_3, axiom, (![X7, Y8] : (p_r(Y8, X7) => ~(p_r(X7, Y8))))).
fof(ax_4, axiom, (i_a != i_b)).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
