% Question: a_in_B
% Format: fof
fof(ax_1, axiom, ($true & (![Y1] : ~(p_r(Y1, i_a) & ((?[Y2] : (p_r(Y1, Y2) & $false)) & (![Y3, Y4] : ((p_r(Y1, Y3) & $false & p_r(Y1, Y4) & $false) => ((Y3 = Y4))))))))).
fof(query, axiom, (~c_B(i_a))).
