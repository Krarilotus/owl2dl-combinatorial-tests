% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) <=> $true))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(X3, Y4) => ($true & (![Y5] : ~(p_s(X3, Y5) & $false)))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
