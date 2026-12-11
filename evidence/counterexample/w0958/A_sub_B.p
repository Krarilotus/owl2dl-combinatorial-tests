% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => (?[Y3, Y4] : (p_r(Y2, Y3) & ($true & (![Y5] : ~(p_r(Y3, Y5) & $false))) & p_r(Y2, Y4) & ($true & (![Y6] : ~(p_r(Y4, Y6) & $false))) & (Y3 != Y4)))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
