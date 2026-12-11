% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_s(X1, Y2) => p_s(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(Y4, X3) => (![Y5] : ($false => (?[Y6] : (p_s(Y5, Y6) & c_A(Y6)))))))).
fof(ax_3, axiom, (![X7] : p_s(X7, X7))).
fof(ax_4, axiom, (![X8, Y9] : ($false => $false))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
