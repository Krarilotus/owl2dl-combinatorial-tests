% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) => ($true & (![Y3] : ~(p_s(X1, Y3) & $false)))))).
fof(ax_2, axiom, (![X4] : p_r(X4, X4))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
