% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (?[Y1, Y2] : (p_r(Y1, i_a) & ($true & (![Y3] : ~(p_r(Y1, Y3) & $false))) & p_r(Y2, i_a) & ($true & (![Y4] : ~(p_r(Y2, Y4) & $false))) & (Y1 != Y2)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
