% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, ((?[Y1] : (p_r(i_a, Y1) & $true)) & (![Y2, Y3] : ((p_r(i_a, Y2) & $true & p_r(i_a, Y3) & $true) => ((Y2 = Y3)))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
