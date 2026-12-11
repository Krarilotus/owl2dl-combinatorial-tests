% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_s(X1, Y2) => (?[Y3] : (p_r(Y3, X1) & ($true & (![Y4] : ~(p_s(Y4, Y3) & $true)))))))).
fof(ax_2, axiom, (![X5, Y6] : (p_r(X5, Y6) => (c_B(Y6) & $true)))).
fof(ax_3, axiom, (![X7, Y8] : (p_s(X7, Y8) => ~(p_s(Y8, X7))))).
fof(ax_4, axiom, ~(p_r(i_a, i_a))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
