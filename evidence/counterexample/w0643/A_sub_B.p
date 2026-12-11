% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, ($true & (![Y1] : ~(p_r(Y1, i_a) & (?[Y2, Y3] : (p_r(Y1, Y2) & $false & p_r(Y1, Y3) & $false & (Y2 != Y3))))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
