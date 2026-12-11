% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) <=> $true))).
fof(ax_2, axiom, (![Y3] : (p_r(Y3, i_a) => c_A(Y3)))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
