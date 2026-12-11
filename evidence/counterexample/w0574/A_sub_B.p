% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (?[Y1, Y2] : (p_r(Y1, i_a) & $true & p_r(Y2, i_a) & $true & (Y1 != Y2)))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
