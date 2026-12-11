% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (((X1 = i_a) | (X1 = i_b)) => (![Y2] : (p_s(Y2, X1) => $true))))).
fof(ax_2, axiom, (![X3, Y4] : (p_s(X3, Y4) => (c_A(X3) | p_r(i_a, X3))))).
fof(ax_3, axiom, (![X5, Y6] : ($false => $false))).
fof(ax_4, axiom, (![X7, Y8] : (p_r(Y8, X7) => ~(p_r(X7, Y8))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
