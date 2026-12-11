% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : ((p_r(X2, X1) & p_s(X3, X2)) => p_r(X3, X1)))).
fof(ax_2, axiom, (![X4, Y5] : ($true <=> p_s(Y5, X4)))).
fof(ax_3, axiom, ~($false)).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
