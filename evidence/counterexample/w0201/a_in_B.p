% Question: a_in_B
% Format: fof
fof(ax_1, axiom, (?[Y1, Y2] : (p_r(i_a, Y1) & $true & p_r(i_a, Y2) & $true & (Y1 != Y2)))).
fof(query, axiom, (~c_B(i_a))).
