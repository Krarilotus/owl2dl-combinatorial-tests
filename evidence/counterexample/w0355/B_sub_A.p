% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) => ($true & (![Y3] : ~(p_r(Y2, Y3) & $false)))))).
fof(ax_2, axiom, (![X4] : p_r(X4, X4))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
