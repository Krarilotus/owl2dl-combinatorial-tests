% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, ((?[Y1] : (p_r(Y1, i_a) & ($true & (![Y2] : ~(p_r(Y1, Y2) & $false))))) & (![Y3, Y4] : ((p_r(Y3, i_a) & ($true & (![Y5] : ~(p_r(Y3, Y5) & $false))) & p_r(Y4, i_a) & ($true & (![Y6] : ~(p_r(Y4, Y6) & $false)))) => ((Y3 = Y4)))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
