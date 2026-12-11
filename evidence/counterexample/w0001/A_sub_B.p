% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> (c_B(X1) | (~(c_B(X1))))))).
fof(ax_2, axiom, (![X2] : ~(c_B(X2) & (~(c_B(X2)))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
