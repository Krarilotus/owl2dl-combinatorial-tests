% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) <=> $true))).
fof(ax_2, axiom, (![X3, Y4] : ($false => (c_A(Y4) | ((Y4 = i_a) | (Y4 = i_b)))))).
fof(ax_3, axiom, (![X5, Y6, Y7] : ((p_s(X5, Y6) & p_s(X5, Y7)) => (Y6 = Y7)))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
