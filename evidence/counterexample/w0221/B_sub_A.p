% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, ((?[Y1] : (p_s(i_a, Y1) & $true)) & (![Y2, Y3] : ((p_s(i_a, Y2) & $true & p_s(i_a, Y3) & $true) => ((Y2 = Y3)))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
