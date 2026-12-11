% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : ((p_r(X1, X2) & p_s(X3, X2)) => $true))).
fof(ax_2, axiom, (![X4, Y5] : (p_s(X4, Y5) => (![Y6] : ($true => (![Y7, Y8] : ((p_r(Y6, Y7) & p_s(Y7, i_b) & p_r(Y6, Y8) & p_s(Y8, i_b)) => ((Y7 = Y8))))))))).
fof(ax_3, axiom, $true).
fof(ax_4, axiom, ~(p_r(i_a, i_b))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
