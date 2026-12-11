% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2, Y3] : ((p_s(Y2, X1) & p_s(Y3, X1)) => (Y2 = Y3)))).
fof(ax_2, axiom, (?[Y4] : (p_s(Y4, i_a) & (![Y5, Y6, Y7] : ((p_r(Y5, Y4) & $true & p_r(Y6, Y4) & $true & p_r(Y7, Y4) & $true) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7))))))).
fof(ax_3, axiom, $true).
fof(ax_4, axiom, (i_a != i_b)).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
