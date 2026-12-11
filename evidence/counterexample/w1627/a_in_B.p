% Question: a_in_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ($true & (![Y3] : ~(p_r(Y3, X1) & ((?[Y4] : (p_r(Y3, Y4) & $false)) & (![Y5, Y6] : ((p_r(Y3, Y5) & $false & p_r(Y3, Y6) & $false) => ((Y5 = Y6))))))))))).
fof(query, axiom, (~c_B(i_a))).
