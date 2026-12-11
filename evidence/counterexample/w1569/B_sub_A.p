% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => (?[Y3, Y4] : (p_r(Y3, X1) & ($true & (![Y5] : ~(p_r(Y3, Y5) & $false))) & p_r(Y4, X1) & ($true & (![Y6] : ~(p_r(Y4, Y6) & $false))) & (Y3 != Y4)))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
