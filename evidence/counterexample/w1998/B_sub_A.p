% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3, Y4] : (p_r(Y2, Y3) & $true & p_r(Y2, Y4) & $true & (Y3 != Y4))) & (![Y5, Y6, Y7] : ((p_r(Y2, Y5) & $true & p_r(Y2, Y6) & $true & p_r(Y2, Y7) & $true) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7)))))))).
fof(ax_2, axiom, p_r(i_a, i_a)).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
