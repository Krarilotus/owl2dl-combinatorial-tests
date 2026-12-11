% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3] : (p_r(Y3, Y2) & $true)) & (![Y4, Y5] : ((p_r(Y4, Y2) & $true & p_r(Y5, Y2) & $true) => ((Y4 = Y5)))))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
