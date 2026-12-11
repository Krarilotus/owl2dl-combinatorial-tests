% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, ((?[Y1, Y2] : (p_s(i_a, Y1) & $true & p_s(i_a, Y2) & $true & (Y1 != Y2))) & (![Y3, Y4, Y5] : ((p_s(i_a, Y3) & $true & p_s(i_a, Y4) & $true & p_s(i_a, Y5) & $true) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5)))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
