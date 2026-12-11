% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3] : (p_r(X1, Y3) & $true)) & (![Y4, Y5] : ((p_r(X1, Y4) & $true & p_r(X1, Y5) & $true) => ((Y4 = Y5)))))))).
fof(ax_2, axiom, p_r(i_a, i_a)).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
