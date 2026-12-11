% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => p_r(X1, Y2)))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(X3, Y4) => ($true & (![Y5] : ~(p_s(Y4, Y5) & $false)))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
