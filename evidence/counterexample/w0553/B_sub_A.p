% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) <=> $true))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(X3, Y4) => (![Y5] : (p_r(Y4, Y5) => c_A(Y5)))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
