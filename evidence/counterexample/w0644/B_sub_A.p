% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, ((?[Y1] : (p_r(Y1, i_a) & $true)) & (![Y2, Y3] : ((p_r(Y2, i_a) & $true & p_r(Y3, i_a) & $true) => ((Y2 = Y3)))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
