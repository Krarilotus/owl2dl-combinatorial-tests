% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, ($true & (![Y1] : ~(p_s(i_a, Y1) & ((?[Y2, Y3] : (p_r(Y1, Y2) & $false & p_r(Y1, Y3) & $false & (Y2 != Y3))) & (![Y4, Y5, Y6] : ((p_r(Y1, Y4) & $false & p_r(Y1, Y5) & $false & p_r(Y1, Y6) & $false) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6))))))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
