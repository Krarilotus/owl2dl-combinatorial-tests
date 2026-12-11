% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> (p_s(X1, X1) | p_s(X1, X1))))).
fof(ax_2, axiom, (![X2] : ~(p_s(X2, X2) & p_s(X2, X2)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
