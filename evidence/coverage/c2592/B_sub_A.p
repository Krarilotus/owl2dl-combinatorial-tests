% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_s(Y2, X1) => (?[Y3] : (p_s(Y3, X1) & (![Y4] : (p_r(Y3, Y4) => c_A(Y4)))))))).
fof(ax_2, axiom, (![X5, Y6] : (p_s(Y6, X5) => p_s(X5, Y6)))).
fof(ax_3, axiom, $true).
fof(ax_4, axiom, (i_a = i_b)).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
