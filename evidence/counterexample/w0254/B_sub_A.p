% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, ($true & (![Y1] : ~(p_s(i_a, Y1) & ((?[Y2] : (p_r(Y1, Y2) & $false)) & (![Y3, Y4] : ((p_r(Y1, Y3) & $false & p_r(Y1, Y4) & $false) => ((Y3 = Y4))))))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
