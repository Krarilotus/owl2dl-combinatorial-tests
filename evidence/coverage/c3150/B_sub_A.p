% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($false <=> p_s(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4] : ~(p_r(X3, Y4) & p_r(Y4, X3)))).
fof(ax_3, axiom, (![X5] : ~(p_r(X5, X5)))).
fof(ax_4, axiom, (![Y6] : (p_s(i_b, Y6) => ($true & (![Y7] : ~(p_r(Y7, Y6) & $false)))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
