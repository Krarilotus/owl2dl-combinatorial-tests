% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_s(Y2, X1) => p_r(X1, Y2)))).
fof(ax_2, axiom, (![X3, Y4] : ($true => (![Y5] : ~(p_r(Y5, Y4) & $true))))).
fof(ax_3, axiom, (![X6, X7, Y8] : ((p_s(X6, Y8) & p_s(X7, Y8)) => (X6 = X7)))).
fof(ax_4, axiom, ~(p_r(i_b, i_b))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
