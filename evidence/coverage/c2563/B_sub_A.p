% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($false <=> $false))).
fof(ax_2, axiom, (![X3, Y4, Y5] : ((p_s(X3, Y4) & p_s(X3, Y5)) => (Y4 = Y5)))).
fof(ax_3, axiom, (![X6, Y7] : (p_s(Y7, X6) => ~(p_s(X6, Y7))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
