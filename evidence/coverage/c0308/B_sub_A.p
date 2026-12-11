% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_s(Y2, X1) => ($true & (![Y3] : ~(p_s(X1, Y3) & (![Y4] : ~(p_s(Y3, Y4) & $true)))))))).
fof(ax_2, axiom, (![X5, Y6] : (p_r(Y6, X5) => (?[Y7] : ($false & p_r(i_b, Y7)))))).
fof(ax_3, axiom, (![X8] : ~(p_r(X8, X8)))).
fof(ax_4, axiom, (![X9, Y10] : ($false => $false))).
fof(ax_5, axiom, p_s(i_b, i_a)).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
