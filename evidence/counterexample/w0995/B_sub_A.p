% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3] : (p_s(X1, Y3) & $true)) & (![Y4, Y5] : ((p_s(X1, Y4) & $true & p_s(X1, Y5) & $true) => ((Y4 = Y5)))))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
