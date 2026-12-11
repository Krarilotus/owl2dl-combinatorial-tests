% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3] : (p_r(Y3, X1) & $true)) & (![Y4, Y5] : ((p_r(Y4, X1) & $true & p_r(Y5, X1) & $true) => ((Y4 = Y5)))))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
