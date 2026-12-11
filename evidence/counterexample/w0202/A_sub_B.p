% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (?[Y1, Y2] : (p_s(i_a, Y1) & $true & p_s(i_a, Y2) & $true & (Y1 != Y2)))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
