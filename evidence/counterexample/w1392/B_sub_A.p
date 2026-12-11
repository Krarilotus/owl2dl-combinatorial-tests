% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> ((![Y2] : ($true => p_r(Y2, i_b))) | $true)))).
fof(ax_2, axiom, (![X3] : ~((![Y4] : ($true => p_r(Y4, i_b))) & $true))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
