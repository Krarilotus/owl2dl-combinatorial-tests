% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : (($true & p_r(X2, X3)) => p_s(X1, X3)))).
fof(ax_2, axiom, (![X4, Y5] : (p_r(Y5, X4) => p_r(X4, Y5)))).
fof(ax_3, axiom, (![X6, Y7, Z8] : ((p_r(Y7, X6) & p_r(Z8, Y7)) => p_r(Z8, X6)))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
